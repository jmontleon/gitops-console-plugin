import * as React from 'react';

import {
  EmptyState,
  EmptyStateBody,
  EmptyStateVariant,
} from '@patternfly/react-core';


interface EnvironmentEmptyStateProps {
  emptyStateMsg: string;
}

const EnvironmentEmptyState: React.FC<EnvironmentEmptyStateProps> = ({ emptyStateMsg }) => (
  <EmptyState  variant={EmptyStateVariant.full}>
    <EmptyStateBody>{emptyStateMsg}</EmptyStateBody>
  </EmptyState>
);

export default EnvironmentEmptyState;
