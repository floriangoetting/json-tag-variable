___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_5N22V",
  "version": 1,
  "displayName": "JSON Tag Settings",
  "categories": [
    "ANALYTICS",
    "CONVERSIONS",
    "MARKETING"
  ],
  "description": "The JSON Tag Settings Variable let\u0027s you configure Global Settings which are applied to all of your JSON Tags. Together with the JSON Tag Template it can send Data in a vendor agnostic way to ssGTM.",
  "containerContexts": [
    "WEB"
  ],
  "securityGroups": []
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "GROUP",
    "name": "librarySettings",
    "displayName": "Library Settings",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "libraryHost",
        "displayName": "JSON Tag Library Hosting",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "jsDelivr",
            "displayValue": "jsDelivr"
          },
          {
            "value": "selfHosted",
            "displayValue": "Self-hosted"
          },
          {
            "value": "none",
            "displayValue": "Do not load library"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "jsDelivr",
        "help": "You have the option here to configure your preferred way to host the JSON Tag Library. The JSON Tag Library is a very lightweight piece of code used to send the data to the Server. You can find more details about the configuration options in the documentation on GitHub: https://github.com/floriangoetting/json-tag"
      },
      {
        "type": "TEXT",
        "name": "libraryVersion",
        "displayName": "Library Version",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "libraryHost",
            "paramValue": "jsDelivr",
            "type": "EQUALS"
          }
        ],
        "help": "If you select jsDelivr as Library Host, you need to specify the release version of JSON Tag. To find the available versions just check the Release Section within https://github.com/floriangoetting/json-tag.",
        "defaultValue": "2.1.0"
      },
      {
        "type": "TEXT",
        "name": "libraryUrl",
        "displayName": "Library URL",
        "simpleValueType": true,
        "help": "If you select the Self-hosted option, you need to specify the URL to the JSON Tag Library here. You can find the different Library Versions in the Release Section of the Github Repository of JSON Tag: https://github.com/floriangoetting/json-tag. Pick your version, search for the dist/jsonTagSendData-min.js file, upload it to your Server and set the url here. You also need to make sure to include your url to the allowed Script Injection Sources in the Permissions tab of the JSON Tag Template to avoid any Prohibited script URL errors.",
        "enablingConditions": [
          {
            "paramName": "libraryHost",
            "paramValue": "selfHosted",
            "type": "EQUALS"
          }
        ],
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "dispatchingSettings",
    "displayName": "Dispatching Settings",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "endpointHostname",
        "displayName": "Endpoint Hostname",
        "simpleValueType": true,
        "help": "The HTTPS Url of your Endpoint at the server. For example \"https://www.domain.com\".",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^https?:\\/\\/[^\\/]+$"
            ]
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "endpointPath",
        "displayName": "Endpoint Path",
        "simpleValueType": true,
        "help": "The path of your endpoint at the server. For example \"/sst/measure\".",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^\\/[^\\/]+(?:\\/[^\\/]+)*$"
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "requestSettings",
        "displayName": "Request Settings",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "SIMPLE_TABLE",
            "name": "requestHeaders",
            "displayName": "Custom Request Headers",
            "help": "Optional header name/value pairs, for example Authorization. Use credentials intended for browser use. Requires JSON Tag Library 2.1.0 or newer and a matching JSON Tag template. Duplicate names and reserved headers are rejected.",
            "simpleTableColumns": [
              {
                "type": "TEXT",
                "name": "name",
                "displayName": "Header Name"
              },
              {
                "type": "TEXT",
                "name": "value",
                "displayName": "Header Value"
              }
            ]
          },
          {
            "type": "SELECT",
            "name": "requestCredentials",
            "displayName": "Request Credentials",
            "simpleValueType": true,
            "defaultValue": "include",
            "selectItems": [
              {
                "value": "include",
                "displayValue": "Include cookies (JSON Client)"
              },
              {
                "value": "omit",
                "displayValue": "Omit cookies"
              },
              {
                "value": "same-origin",
                "displayValue": "Same-origin cookies only"
              }
            ],
            "help": "Keep Include for existing JSON Client integrations. Choose Omit if your endpoint must not receive cookies. Beacon uses fetch keepalive when custom headers or another credentials mode are configured."
          },
          {
            "type": "CHECKBOX",
            "name": "addKeepaliveHeader",
            "checkboxText": "Add X-Keepalive-Request header",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "Keep enabled for JSON Client. Disable for endpoints whose CORS policy does not allow this header."
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "enableDataCollection",
        "displayName": "Enable Data Collection",
        "simpleValueType": true,
        "help": "This field can contain a variable which returns true or false and based on this, the whole Data Collection is enabled or disabled. This can be very handy to disable the data collection for bot traffic or based on a consent status if you don't want to use Blocking Trigger for this purpose.",
        "defaultValue": true
      },
      {
        "type": "GROUP",
        "name": "compressionAndEncodingSettings",
        "displayName": "Compression and Encoding Settings",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "TEXT",
            "name": "enableGzip",
            "displayName": "Enable GZIP Compression of JSON Post Body",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "This field can contain a variable which returns true or false and based on this, the JSON POST Body is compressed with the GZIP Compression or it is send uncompressed. The GZIP Compression will be always disabled for WebKit Browsers like Safari even if GZIP Compression is activated here. The reason is, that WebKit Browsers do not fully support GZIP Compression."
          },
          {
            "type": "CHECKBOX",
            "name": "enableBase64Fallback",
            "checkboxText": "Enable Base64 Encoding Fallback",
            "simpleValueType": true,
            "help": "This option allows you to activate the Base64 encoding for cases where gzip compression is not available (e.g. webkit browsers or sendBeacon or fetch keepalive requests). If the enableGzip flag is not activatated from the template, this option has no effect.\n\nBase64 has the benefit, that it makes the payload unreadable which is a natural protection for many automatic SQL injection attempts. But it does not compress the size of the requests like gzip does.\n\nPlease ensure updating JSON Client to the newest version before activating this checkbox. You will see requests to \"/yourendpoint/ba\" in the browser for base64 encoded requests.",
            "defaultValue": false
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "eventBatchingSettings",
        "displayName": "Event Batching Settings",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "enableEventBatching",
            "checkboxText": "Enable Event Batching",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "When batching is enabled, only events sent with the `fetch` method are queued on `window` and sent together after the configured delay. Failed `fetch` requests are added back to the in-memory queue for a retry with the next flush. Events sent with `sendBeacon` and `fetchKeepalive` bypass the queue and are sent immediately. The queue is intentionally not persisted across full page reloads."
          },
          {
            "type": "TEXT",
            "name": "eventBatchingDelay",
            "displayName": "Event Batching Delay",
            "simpleValueType": true,
            "help": "Delay in milliseconds before queued events are flushed. If not specified, `150` is used.",
            "defaultValue": 150,
            "enablingConditions": [
              {
                "paramName": "enableEventBatching",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "eventBatchingMaxSize",
            "displayName": "Event Batching Max Size",
            "simpleValueType": true,
            "help": "Maximum number of events that are sent in one batch. If not specified, `20` is used.",
            "defaultValue": 20,
            "enablingConditions": [
              {
                "paramName": "enableEventBatching",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "eventBatchingMaxRetries",
            "displayName": "Event Batching Max Retries",
            "simpleValueType": true,
            "help": "Maximum number of automatic retry attempts for failed batched fetch requests. If not specified, 3 is used. After the limit is reached, automatic timer retries stop and queued events are retried when the next event is added.",
            "defaultValue": 3,
            "enablingConditions": [
              {
                "paramName": "enableEventBatching",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "globalPayloadSettings",
    "displayName": "Global Payload Settings",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "addCommonData",
        "checkboxText": "Add Common Data",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "This checkbox let's you control if you want common data included in the JSON Tags which use this Settings Variable. The common data is useful to support basic functionalities of most Server Tags. If you wish to use your own data model instead, just uncheck the option.\n\nThe following common data will be included when the option is activated:\n \n<ul>\n<li>page_location</li>\n<li>page_path</li>\n<li>page_hostname</li>\n<li>page_referrer</li>\n<li>page_title</li>\n<li>page_encoding</li>\n<li>screen_resolution</li> <li>viewport_size</li>\n<li>language</li>\n</ul>"
      },
      {
        "type": "CHECKBOX",
        "name": "addTimestamp",
        "checkboxText": "Add Timestamp",
        "simpleValueType": true,
        "help": "This checkbox allows you to control, if the timestamp in milliseconds since epoch should be added to the payload of the JSON Tags which use this JSON Tag Settings Variable."
      },
      {
        "type": "TEXT",
        "name": "timestampEventKey",
        "displayName": "Timestamp Event Key",
        "simpleValueType": true,
        "defaultValue": "timestamp",
        "help": "The Key to be used in the payload to send the timestamp to the Server Endpoint.",
        "enablingConditions": [
          {
            "paramName": "addTimestamp",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "globalPayloadData",
        "displayName": "Global Event Payload",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Payload Key",
            "name": "payloadKey",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Payload Value",
            "name": "payloadValue",
            "type": "TEXT"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "processingSettings",
    "displayName": "Processing Settings",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "cleanPayload",
        "checkboxText": "Clean JSON Payload",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "If this checkbox is enabled, the event specific and global payload will be recursively cleaned by removing empty, null and undefined values. It will also remove the parent objects if they contain only empty or invalid values after the cleaning."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "responseSettings",
    "displayName": "Response Settings",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "pushResponseInDataLayer",
        "checkboxText": "Push Response in Data Layer",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "If this checkbox is enabled, the Device ID, Session ID and the configured tag responses will be pushed to the data layer to enable an easy access if needed, even if the Device and Session cookies are set with HTTP-Only Cookies."
      },
      {
        "type": "TEXT",
        "name": "dataLayerName",
        "displayName": "Data Layer Name",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "pushResponseInDataLayer",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "help": "You can specify the name of your Data Layer here in case you are not using the default \"dataLayer\" as a Data Layer name.",
        "defaultValue": "dataLayer"
      },
      {
        "type": "TEXT",
        "name": "dataLayerEventName",
        "displayName": "Data Layer Event Name",
        "simpleValueType": true,
        "defaultValue": "jsonclientResponse",
        "help": "You can define the name of the Data Layer Event here if you wish to use a different Data Layer Event name than the default name \"jsonclientResponse\".",
        "enablingConditions": [
          {
            "paramName": "pushResponseInDataLayer",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "debuggingSettings",
    "displayName": "Debugging Settings",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "xGtmServerPreviewToken",
        "displayName": "X-Gtm-Server-Preview Token",
        "simpleValueType": true,
        "help": "This field allows you to specify the X-Gtm-Server-Preview header manually in order to be able to debug the requests in the ssGTM Preview Mode. The JSON Tag Library will use this token to add the X-Gtm-Server-Preview header to the requests.\n\nThis could be a static value or a value read from a cookie where you store this information for example.\n\nSetting this field is normally not needed if you test in the same browser where the ssGTM Preview mode is running but it can be helpful if you test in one browser and use a different browser for the ssGTM Preview mode. It is also helpful when you want to debug App Webview Hits in the ssGTM Preview mode."
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

return {
  type: 'jsontag',
  libraryHost: data.libraryHost,
  libraryVersion: data.libraryVersion,
  libraryUrl: data.libraryUrl,
  endpointHostname: data.endpointHostname,
  endpointPath: data.endpointPath,
  enableDataCollection: data.enableDataCollection,
  enableGzip: data.enableGzip,
  enableBase64Fallback: data.enableBase64Fallback,
  enableEventBatching: data.enableEventBatching,
  eventBatchingDelay: data.eventBatchingDelay,
  eventBatchingMaxSize: data.eventBatchingMaxSize,
  eventBatchingMaxRetries: data.eventBatchingMaxRetries,
  addCommonData: data.addCommonData,
  addTimestamp: data.addTimestamp,
  timestampEventKey: data.timestampEventKey,
  globalPayloadData: data.globalPayloadData,
  cleanPayload: data.cleanPayload,
  pushResponseInDataLayer: data.pushResponseInDataLayer,
  dataLayerName: data.dataLayerName,
  dataLayerEventName: data.dataLayerEventName,
  requestHeaders: data.requestHeaders,
  requestCredentials: data.requestCredentials,
  addKeepaliveHeader: data.addKeepaliveHeader,
  xGtmServerPreviewToken: data.xGtmServerPreviewToken
};


___TESTS___

scenarios: []


___NOTES___

Created on 3.2.2025, 13:12:02


