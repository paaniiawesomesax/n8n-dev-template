// n8n-globals.d.ts
import { INodeExecutionData } from 'n8n-workflow';

declare global {
  const $input: {
    all: () => INodeExecutionData[];
    first: () => INodeExecutionData | undefined;
    last: () => INodeExecutionData | undefined;
    item: INodeExecutionData;
  };
  const $json: Record<string, unknown>;
  const $node: Record<string, unknown>;
  const $workflow: Record<string, unknown>;
  const $execution: Record<string, unknown>;
  const $items: INodeExecutionData[];
  const $item: (index: number) => INodeExecutionData;
  const $binary: Record<string, unknown>;
  const $position: number;
  const $thisItem: INodeExecutionData;
  const $thisItemIndex: number;
  const $now: Date;
  const $today: Date;
  const $jmespath: (data: unknown, query: string) => unknown;
}

export {};
