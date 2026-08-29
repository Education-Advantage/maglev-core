# frozen_string_literal: true

module Maglev
  module Content
    class SectionContent
      include ActiveModel::Model
      include Maglev::Content::EnhancedValueConcern

      attr_accessor :id, :type, :settings, :blocks, :definition, :theme_id, :lock_version

      def persisted?
        true
      end

      def sticky?
        definition.viewport_fixed_position?
      end

      delegate :site_scoped?, to: :definition

      def type_name
        definition.human_name
      end

      def blocks?
        blocks.present?
      end

      def block_definitions
        definition.blocks
      end

      def root_blocks
        # NOTE: a block whose type is root-eligible (root: true, the default) can still be
        # nested under another block when its type is also accepted as a child
        # (e.g. a navbar menu_item inside another menu_item). Selecting blocks by their
        # definition's root? flag would return those nested blocks as well, rendering them
        # twice in the editor tree. So we filter on the parent_id instead, like the
        # front-end block tree builder does.
        blocks.select { |block| block.parent_id.blank? }
      end

      # return the definitions of root blocks that can be added
      def root_block_definitions
        definition.root_blocks.select { |block_definition| blocks.can_add?(block_definition.type) }
      end

      # return the definitions of blocks that can be added as children of the given block
      def child_block_definitions_of(block_id)
        accepted_block_types = blocks.find(block_id).accepted_child_types
        definition.blocks.select do |block_definition|
          accepted_block_types.include?(block_definition.type) && blocks.can_add?(block_definition.type)
        end
      end

      def blocks_label
        definition.human_blocks_label(::I18n.t('maglev.editor.section_blocks.breadcrumb'))
      end

      def child_blocks_of(block_id)
        blocks.select { |block| block.parent_id == block_id }
      end

      def build_blocks(raw_section_content)
        self.blocks = Maglev::Content::BlockContent::AssociationProxy.new(
          section_content: self,
          raw_blocks_content: raw_section_content['blocks']
        )
      end

      def self.build_many(theme:, content:)
        content.map do |raw_section_content|
          build(theme: theme, raw_section_content: raw_section_content)
        end
      end

      def self.build(theme:, raw_section_content:)
        new(
          id: raw_section_content['id'],
          definition: theme.sections.find(raw_section_content['type']),
          type: raw_section_content['type'],
          settings: Maglev::Content::SettingContent::AssociationProxy.new(raw_section_content['settings']),
          theme_id: theme.id,
          lock_version: raw_section_content['lock_version']
        ).tap do |section_content|
          section_content.build_blocks(raw_section_content)
        end
      end
    end
  end
end
