import * as React from 'react';

import { ColoredIconProps } from '@openshift-console/dynamic-plugin-sdk';
import {
  ArrowCircleUpIcon,
  ResourcesAlmostFullIcon,
  ResourcesFullIcon,
  SyncAltIcon,
  UnknownIcon,
} from '@patternfly/react-icons';
import dangerColor/* CODEMODS: you should update this color token, original v5 token was global_danger_color_100 */ from "@patternfly/react-tokens/dist/js/t_temp_dev_tbd";
import blueDefaultColor from '@patternfly/react-tokens/dist/js/global_default_color_200';
import disabledColor/* CODEMODS: you should update this color token, original v5 token was global_disabled_color_100 */ from "@patternfly/react-tokens/dist/js/t_temp_dev_tbd";
import blueInfoColor/* CODEMODS: you should update this color token, original v5 token was global_palette_blue_300 */ from "@patternfly/react-tokens/dist/js/t_temp_dev_tbd";
import warningColor/* CODEMODS: you should update this color token, original v5 token was global_warning_color_100 */ from "@patternfly/react-tokens/dist/js/t_temp_dev_tbd";

export {
  BlueInfoCircleIcon,
  ColoredIconProps,
  GreenCheckCircleIcon,
  RedExclamationCircleIcon,
  YellowExclamationTriangleIcon,
} from '@openshift-console/dynamic-plugin-sdk';

export const GrayUnknownIcon: React.FC<ColoredIconProps> = ({ className, title }) => (
  <UnknownIcon color={disabledColor.value} className={className} title={title} />
);

export const BlueSyncIcon: React.FC<ColoredIconProps> = ({ className, title }) => (
  <SyncAltIcon color={blueInfoColor.value} className={className} title={title} />
);

export const RedResourcesFullIcon: React.FC<ColoredIconProps> = ({ className, title }) => (
  <ResourcesFullIcon color={dangerColor.value} className={className} title={title} />
);

export const YellowResourcesAlmostFullIcon: React.FC<ColoredIconProps> = ({ className, title }) => (
  <ResourcesAlmostFullIcon color={warningColor.value} className={className} title={title} />
);

export const BlueArrowCircleUpIcon: React.FC<ColoredIconProps> = ({ className, title }) => (
  <ArrowCircleUpIcon color={blueDefaultColor.value} className={className} title={title} />
);
