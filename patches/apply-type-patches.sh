#!/bin/bash
# Patches for React 18 / PF6 type compatibility
# Run after yarn install to fix missing children props and extra DataView cell properties

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

# --- @openshift-console/dynamic-plugin-sdk ---

SDK_CONSOLE_TYPES="$ROOT_DIR/node_modules/@openshift-console/dynamic-plugin-sdk/lib/extensions/console-types.d.ts"
SDK_DASHBOARD_TYPES="$ROOT_DIR/node_modules/@openshift-console/dynamic-plugin-sdk/lib/extensions/dashboard-types.d.ts"
SDK_LIST_PAGE_BODY="$ROOT_DIR/node_modules/@openshift-console/dynamic-plugin-sdk/lib/app/components/factory/ListPage/ListPageBody.d.ts"

# Add children to TableDataProps
if ! grep -q 'children.*ReactNode' "$SDK_CONSOLE_TYPES" 2>/dev/null; then
  sed -i 's/export type TableDataProps = {/export type TableDataProps = {\n    children?: React.ReactNode;/' "$SDK_CONSOLE_TYPES"
fi

# Add children to CreateWithPermissionsProps (used by ListPageCreate)
if ! grep -q 'children.*ReactNode' "$SDK_CONSOLE_TYPES" 2>/dev/null; then
  sed -i 's/export type CreateWithPermissionsProps = {/export type CreateWithPermissionsProps = {\n    children?: React.ReactNode;/' "$SDK_CONSOLE_TYPES"
fi

# Add children to StatusPopupSectionProps
if ! grep -q 'children.*ReactNode' "$SDK_DASHBOARD_TYPES" 2>/dev/null; then
  sed -i 's/export type StatusPopupSectionProps = {/export type StatusPopupSectionProps = {\n    children?: React.ReactNode;/' "$SDK_DASHBOARD_TYPES"
  sed -i 's/export type StatusPopupItemProps = {/export type StatusPopupItemProps = {\n    children?: React.ReactNode;/' "$SDK_DASHBOARD_TYPES"
fi

# Add children to ListPageBody
sed -i 's/declare const ListPageBody: React.FC;/declare const ListPageBody: React.FC<{ children?: React.ReactNode }>;/' "$SDK_LIST_PAGE_BODY"

# --- @patternfly/react-data-view ---

for VARIANT in esm cjs; do
  DV_TABLE="$ROOT_DIR/node_modules/@patternfly/react-data-view/dist/$VARIANT/DataViewTable/DataViewTable.d.ts"
  if [ -f "$DV_TABLE" ]; then
    # Add id to DataViewTh
    if ! grep -q 'id.*string' "$DV_TABLE" 2>/dev/null; then
      sed -i '/props?: ThProps;/a\    /** Optional column identifier */\n    id?: string;' "$DV_TABLE"
    fi
    # Add id and dataLabel to DataViewTd
    if ! grep -q 'dataLabel.*string' "$DV_TABLE" 2>/dev/null; then
      sed -i '/props?: TdProps;/a\    /** Optional cell identifier */\n    id?: string;\n    /** Optional data label */\n    dataLabel?: string;' "$DV_TABLE"
    fi
  fi
done

echo "Type patches applied successfully."
