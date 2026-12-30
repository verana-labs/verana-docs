import type { SidebarsConfig } from "@docusaurus/plugin-content-docs";

const sidebar: SidebarsConfig = {
  apisidebar: [
    {
      type: "doc",
      id: "reference/hosting-provider-api/verifiable-service-hosting-provider-api",
    },
    {
      type: "category",
      label: "UNTAGGED",
      items: [
        {
          type: "doc",
          id: "reference/hosting-provider-api/get-provider",
          label: "Read the signed descriptor",
          className: "api-method get",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/get-catalogue",
          label: "Read the catalogue",
          className: "api-method get",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/get-catalogue-item",
          label: "Read an item",
          className: "api-method get",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/create-challenge",
          label: "Ask for a challenge",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/create-token",
          label: "Exchange a signature for a token",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/get-session",
          label: "Read the session",
          className: "api-method get",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/delete-session",
          label: "Sign out",
          className: "api-method delete",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/get-customer",
          label: "Read the customer account",
          className: "api-method get",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/accept-terms",
          label: "Accept the terms",
          className: "api-method put",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/close-customer",
          label: "Close the customer account",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/prepare-service",
          label: "Prepare a service",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/list-services",
          label: "List the services",
          className: "api-method get",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/get-service",
          label: "Read a service",
          className: "api-method get",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/change-service",
          label: "Change the item of a service",
          className: "api-method patch",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/discard-service",
          label: "Discard a service",
          className: "api-method delete",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/suspend-service",
          label: "Suspend a service",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/resume-service",
          label: "Resume a service",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/close-service",
          label: "Close a service",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/prepare-next-identifier",
          label: "Prepare a next identifier for a service",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/discard-next-identifier",
          label: "Discard the next identifier of a service",
          className: "api-method delete",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/create-archive",
          label: "Ask for an archive of the data of a service",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/import-archive",
          label: "Give a service the archive of another host to read",
          className: "api-method post",
        },
        {
          type: "doc",
          id: "reference/hosting-provider-api/list-events",
          label: "Read the events",
          className: "api-method get",
        },
      ],
    },
  ],
};

export default sidebar.apisidebar;
