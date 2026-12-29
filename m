Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD70606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 06:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GnTFsyke
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C74AC10E69D;
	Tue, 29 Dec 2026 06:48:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AED7510E4F1;
 Tue, 29 Dec 2026 06:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798526909; x=1830062909;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=FXu/3zFR1HYq7NpgAJLallBlQaaXECpPYk1pLZN/mCU=;
 b=GnTFsykeUVDoRvxuHxAdZUhYkxdGCZc6+Wq7AKgpOCBTjLpAzQMSm0jA
 Bw1T8CDxfD3qCdAOqIQnaDqt37N/F0GmpmgkRYfnKecuiBQBw1Js9KedZ
 jhzkMauJBTVUf7TRc0WEz46+H8iShFxNlIVvOtW5Fd7olLxxR1GOJhXw7
 C8n7RwiZX59Melzy662Gjz32gr9SEhjS8DuhWlNOsPyBccPGEmMI9AhWc
 gbmKv/pQAeiaIjFRl3iNHFKUtB3cRHxAt08wuOiAJKTfwuM4p1UlLXAHE
 9KBczGH1hngQ1Rai86+/cs4IBJj2hz9t+ERbE5RNOmyfIlDLTpBnJnCkY g==;
X-CSE-ConnectionGUID: KLxxVXYySdi9QhN6TSgxVA==
X-CSE-MsgGUID: QAWfYn2BTv2FuTK58zrYsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7518309"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7518309"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:48:28 -0800
X-CSE-ConnectionGUID: Iqtpjd7XQFGLzQfluPVFCA==
X-CSE-MsgGUID: wo7V1DgSQyC8M6BDF4oBRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22044090"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:48:20 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:48:16 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:48:16 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:48:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=snoi1UX8qy88GlyqWguguvD5jH6mTie7UALLlZgaCXJeTso/l1/ndmF4GbrHcvXSOYgX3FUDgCgCc7gqoOLqNHChyLFlIcJTscKaQ85FsTn1yUTjFYeePpcG3iWsCSsgINjR/raH3ye3btowm4F//LirwUoDv3d8PFaVk/BRhx9AmCFSz0z0YlER/R1/7AIOjAaaXLRZ1L8pgkFvfK/FNzj+zW85Of0RKEkp+ZyJO1ws4nFSOuiziQOo0QyHyaB80Jx+Tl+Ff9Klc8GgylKoU01QBcesf2F4+5B+R2ErwjRSU5roqZBSGE1Befq1lWt54caQUl2Msnu9zP7Zf8Sx4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FXu/3zFR1HYq7NpgAJLallBlQaaXECpPYk1pLZN/mCU=;
 b=PVDUGvL4qnAikFQrzwRA+R45bCQfRzwVLcnXfJ44miwsxsBeX0Gmc71dnV9Wod2YUiQC7Z4EVquvx4rycDeaXpVRjpXtVEegN0Io2Z6P4h90Qbnf53tKDb3qzVeoq7ncy+Lr4HM3HMGWT/KPLz4s9af4MEDjrgfgd6VZLkj3zsUj9Mq6pkcERhXwSkZwX6Chz+OIt5ww9p7Ms2uoIgVWUCHzz0phcBbcBJWcZRalZr/bsiepdBdh0wstLXxIsqTd+qugEmadCmph/EupvKe51iPtahCGqLj6FW3l79ZCMW+ehL1yqhCciB3XwfFDH/NK02Cd63ApRDKvZ7VFziQDJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH0PR11MB5524.namprd11.prod.outlook.com (2603:10b6:610:d7::6)
 by IA1PR11MB7269.namprd11.prod.outlook.com (2603:10b6:208:42b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Tue, 29 Dec
 2026 06:48:10 +0000
Received: from CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46]) by CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:48:09 +0000
Message-ID: <3330c470-2e6f-44de-ac68-da1235f4a5b1@intel.com>
Date: Mon, 28 Dec 2026 22:47:21 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v2 00/11] drm/ttm, drm/xe: Per-BO host NUMA memory policy
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>, Natalie Vock
 <natalie.vock@gmx.de>, Arunpravin Paneer Selvam
 <Arunpravin.PaneerSelvam@amd.com>, Huang Rui <ray.huang@amd.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 "Rodrigo Vivi" <rodrigo.vivi@intel.com>
CC: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, Matthew Auld
 <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>,
 <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>
References: <20261124062123.2431244-13-himal.prasad.ghimiray@intel.com>
Content-Language: en-US
From: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
In-Reply-To: <20261124062123.2431244-13-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0147.namprd03.prod.outlook.com
 (2603:10b6:303:8c::32) To CH0PR11MB5524.namprd11.prod.outlook.com
 (2603:10b6:610:d7::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR11MB5524:EE_|IA1PR11MB7269:EE_
X-MS-Office365-Filtering-Correlation-Id: 787e7a8a-f790-4df7-b7d8-08df6577b347
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261009220027099003|261102124527099003|261102123227099003|261009223027099003|261009221727099003|261009223327099003|261009221227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: j6c6Ay35TtEfTNH6CF/zxcWizjZ12liw+KTjWVd+cu70Ih3OlACqDzxK2IiFF0ZUPY40LbpUvYy45u7Kw3c9cPc/EZNXiVps1Y65WDgYlIzAxFusgXGLap0u3cFTKhZKOPRpbzC9743yOkViZ+oLbY7aQAmsBbyn0tZ3v0CfVDRt2D+Xt+qN/OO7peXR3V5xDKCHSXhaFr+3o2uFjoj7oJOuviVktSYoU9085cb1cYaXEeQLDaQBO7DH+06DWM+9Eg0ilmilzQqO8NMZ/yRKdw/FTTv6Rxn65+AK34VrSuPV9BjxM1X2+i3Q6+iMQZTOk8fnxcTl4Z6lBTaDa7vsmCqmCAdfa90VX30+pfUuSrHixi9gIvuAoizCDybnB1zhroyhx+aTCONcEi0Hg+V8dpg/R1FxijkR2mrT2XMQbs3XiDctKujZyU/iEXA9YeufuVnLLhbeQBLA8Yslva0qrk7f4U7UFo22ZhaU8lM0HWiXBnBpRWlk5rsc/d9NT+6uiZDQfZYhZCaKBiYhR4LVDYioIkybetulbZHp1FYk3S6fAAknqXInhFv72c1w3Nwhh0fQESOi2M/PKGfLtSHPEI53b1jpicClloD28a/rq0VeCg3YbDbzYG7+39HbF+Rf
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5524.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009220027099003)(261102124527099003)(261102123227099003)(261009223027099003)(261009221727099003)(261009223327099003)(261009221227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YXZlQ3FuYmtiS2twalAvQ2ZSL0JXU2dleWV4MkRjbmpjWDNQdldyakR3Rm9a?=
 =?utf-8?B?Z0YyeGRPVW5uMnpieFFIL2V2ak51ZG8yekhzanJrdGRiZDQ2My9UeDhyTG5P?=
 =?utf-8?B?ODNscFpPYXA4RjZRalNpRTdWVnBoeWx6L0pxZy84R2xQMmgrM292WXNMbmFL?=
 =?utf-8?B?SkRoU1o0TmpUS2VrVTFUazVxb3NodjFEaC9sUXBHU29wN2ZpbzhsWE9BcUR6?=
 =?utf-8?B?cm9aelhTdzZhS2E0SGRwVG9YMldxb2pCTVF4MTloSkFsMlVOYmhnZEdmN3JR?=
 =?utf-8?B?Z2tURVlVR1BpYlRoRmoyRCtCRTVNQWU2QmF6TVRiUWRSczRXS0ZxM3RLb01u?=
 =?utf-8?B?ajlyOUdmdE1uRSt5YmN5dGdWNnRLNW9Na05MQ0pVK3RxOTZMOFo1M1RUSnVp?=
 =?utf-8?B?aW5DMzY4YnNxNnFnQVhYNkRLOEpoTC9DWDZjNXVHRE0xc2JGM1A2dFNtNStn?=
 =?utf-8?B?MzVJelpHaVYxT1pvZUU3WFp3bUhrSVk1Q3ZDRW9McFJ6SmN1Ri9NWnFHeGZ0?=
 =?utf-8?B?NEFIdDFVKzh1Tjh1akRUZ2NzWDg2dnVSaVAzZTFGMXV2ekRoa0dMeDlyYkpB?=
 =?utf-8?B?QlZkOGZHdlppYzdQYnlxc1R2dW4wMFByYXNYNnJvR2ZHR2paU0NGbW5iNkMz?=
 =?utf-8?B?MWFXQmdKQmpIVmhkWDZpMEx0d3U3b2Q0U2htTHRiV2d2UU9iUDBlWUFkRE42?=
 =?utf-8?B?bXo2MFFwYUNTZE5WbDlDa2JFVW85YWI4enU1WHBLSVY5MTBXWC9wK1Byd3RT?=
 =?utf-8?B?NjNkWTlhMVpHOVl4RlozUlVBMFdrUXphUFJjb3ZvWGwwOG9TQU5zZmdBZ3ov?=
 =?utf-8?B?SmdCM3YyQndKTWpkK05uamtOTklJN2w3WGdHRDdCOEZIeFJCcEVlVEVpOTRP?=
 =?utf-8?B?VW1ZMGN4MDFXdVpqcE81dUlIMlBnKy9WeG5oa2YzZExNUDhma0VXVnZiRzRB?=
 =?utf-8?B?NmhUemRVazJJclR5NTBpS0ZYK3RVcHJlYVRxM0lueG95ZGtJWGVpOHluL29p?=
 =?utf-8?B?dWNqT3pFeEs5YnpFUzdoUU9teGZnc3RmN0xlWXNRa1RuS1B2OG4ySUxaOEdD?=
 =?utf-8?B?MVJqMktrM0hBRlk0VjNYVEVJMkI5dWtEZlNEUnd6aXdiN1ZMaHl5YzVqS2lZ?=
 =?utf-8?B?NUIvVlJMTlBLWmViSHVmQzNEZ1FkN0thYmd1L3NmbjBlRnhLZFN5MlhkYU90?=
 =?utf-8?B?bFc1d2QxNTdiYzZlRnY4VFF6djRzMDFYNC9EMzlvUXRleG5NVGd1M2JqaUZV?=
 =?utf-8?B?bzdqU3FxbmNiLzJwK0xhN21vNWxnTHoxOSttdHkrM0ljRUlYY1c0aHU0YjFS?=
 =?utf-8?B?SVZwQm5lL0huYkhPWE9PVzRUcThpRXVkanVuZUVMZ2V0QkhwRzNXMzZnam1W?=
 =?utf-8?B?MFlZazRpY1kzVjZpQ2xzZlpZdTZScC8vRHpOU2JRanRXV25pTU4rRmFMQkpE?=
 =?utf-8?B?TCtIWWJDQXZIeTNZajBTU2Q4c0Y0Z05NMDhwQ25OQ2pWbk5lSUFIM1ovdzNQ?=
 =?utf-8?B?UFBrallFTEZZNWdSMWlmZkRQcHNRazd3Si8zSWl0cGNzUHJEdGxsR2UxYUJw?=
 =?utf-8?B?d2R6ZWxWY1Z3WFZFK3RtSU5UZC8rY3lyQXJ3SzkyRm81MU0xQ1l0SFVZMTZq?=
 =?utf-8?B?WVAxTVdDYlQ3K0FiSVcwOVBCeENXeCtkL29yWGVzeU5yYUl5R0RMR3E3OUk2?=
 =?utf-8?B?OGhlcXdmTGIyOS8ydlF3UUxVb3F5TFh4a1Y5RHhnY0RXNkxwWXkrd0NCeThK?=
 =?utf-8?B?VlJqOUxiSmhEcG84QitRc3F5cDJCbDFwRUZpZFBxNWg3cWZLM1E2RTNQQzBC?=
 =?utf-8?B?bnh4WW5FV251NHpLS2pqdUhQbWFhNndqR1B6VUNERkRpV3RJbDRVZERFaXNN?=
 =?utf-8?B?T0tqWE9YcEZkNkV6S2pXZ0pYU1pZell2c09VWndnZWF0Y3FQVGtCcnNZSW1E?=
 =?utf-8?B?bllveDhSY2tXM1VaNXd5QzgzRklVZkxmcG11NlI0V1pNZC9XVDhhczRIY2tJ?=
 =?utf-8?B?RWxFR3pGV21TVjdhR0RTY3pTaTdRT21vSmtiY1N5QVY5T0tRSFIxTW5JRHVZ?=
 =?utf-8?B?ZUYvU01BU0hGc3JuOWsxR1FiZjMwYlRIUHlqRlJZN0EzaVc1MnlzYnRwN3RL?=
 =?utf-8?B?dHlURng2ZnU0ZUg1ZFZrVCtIcU8vS01mRllkdWN0cnpzUExpeVo1R1Qvck95?=
 =?utf-8?B?VHFHOU9HanY0Q3UyOVphZzhSWUJrKy80VnlrdUF6RWx3aE9ZeHF4d3NqSnRF?=
 =?utf-8?B?cWxPc3dCMkFUWTlDYlAvMUdEZEdMcFdHK0xkakJXTnBCa3lsY0MzdW1zZzBI?=
 =?utf-8?B?QlMyQTNWTDJyRkJkcnFZZUhzNmtMYVpUczJEblRrYk1qei9ZZVIvYUhCUnBv?=
 =?utf-8?Q?l9PGemNQox4ydu4I=3D?=
X-Exchange-RoutingPolicyChecked: XY1RA+7fq2F+uPmFaqBYgMnKk7dvM/eMgXngzFCj8KDR2euwTtYrrPFAo3iFvFi0Mjx7I3RP1UJ7Ii3aAOo5W+7gvZsqXFxp5hwD31V8BTzc8EYgGloBciyIuTk/FHbe9b0SgoBZUbgUL43uLaXoAHbnTrGM1tHgnG/N277JpplsK2SHyvu76otVTF0Mxvlvnk6iTwPOXZDA2rx5hH4CuxYPs6tB4sZ4KNgEaLe31/xbcxrbrXAvDpb7YzK9k5RChxkstXOII+miyQAPwaYnWFT104tfSfdyGwvEQkSdzLE6rZOQ5p93TkvIrhoUvo9c/HftBgMkARWlFUCfdbVRuQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 787e7a8a-f790-4df7-b7d8-08df6577b347
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5524.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:48:09.6758 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CqTUpKtHDaeO9R3it0tjCbnY/yZypGs2jSiEZu0EbAA2CzoMikn3laThzVW0Jb6DG0tnMnB84SDt1km7+Nn3LNWd7qSZodPYHZyMz6mndXQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7269
X-OriginatorOrg: intel.com
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Himal,

On 11/23/26 10:21 PM, Himal Prasad Ghimiray wrote:
> The backing pages of an Xe system memory BO are allocated on the device
> local node (dev_to_node()), or on the allocating CPU's node when the
> device has none. That is fine when CPU and GPU access a buffer from the
> same place, but not in general:
> 
> - On multi-socket systems, and where the GPU's PCIe/CXL link attaches
>    to a different node than the threads using a buffer, the cost of
>    accessing a BO depends on which node backs its pages. The device
>    local node is not always the best choice.
> - A runtime often knows where a BO should live: the node of the CPU
>    threads producing or consuming it, the node closest to the link the
>    GPU uses, or a set of nodes chosen to balance memory bandwidth. Today
>    it has no way to express that for driver allocated system memory.
> - mbind()/set_mempolicy() do not help: BO pages are allocated by the
>    driver, not through the task's fault path, and BO CPU mappings are
>    VM_PFNMAP.
> 
> This series lets userspace select a host NUMA memory policy per BO at
> creation time, using the same vocabulary as mbind(): a mode and a
> nodemask.
> 
> UAPI:
> - New DRM_XE_GEM_CREATE_EXTENSION_SET_MEMPOLICY GEM_CREATE extension
>    with struct drm_xe_gem_create_mempolicy { mode, flags, nodemask,
>    maxnode }. The nodemask is a user pointer to an unsigned long array
>    of maxnode bits, as for mbind().
> - Modes:
>    - PREFERRED: one node, best effort, falls back under memory pressure
>      (like MPOL_PREFERRED).
>    - BIND: only the nodes in the mask, never falls back outside it, so
>      the allocation fails with -ENOMEM when they are exhausted (like
>      MPOL_BIND).
>    - INTERLEAVE: pages spread round-robin across the nodes in the mask
>      (like MPOL_INTERLEAVE).
> - Not attaching the extension keeps the current default placement.
> - Unknown modes, non-zero flags or pad, empty masks, bits at or above
>    maxnode, nodes without memory, PREFERRED with more than one node, and
>    BOs that can't be placed in system memory are rejected with -EINVAL.
> - The policy is captured at creation and applied whenever the backing
>    pages are allocated, including late populate and shrinker restore.
> - New DRM_XE_DEVICE_QUERY_MEMPOLICY reports a bitmask of supported
>    modes, so userspace can probe support before creating BOs. A mode the
>    device cannot apply is rejected with -EOPNOTSUPP. Further modes, such
>    as weighted interleave, can be added as new mode values and reported
>    through the same query.
> 
> TTM:
> - struct ttm_operation_ctx gains numa_info { policy, nodes }. The
>    default TTM_NUMA_POLICY_NONE is zero, so existing zero-initialized
>    users are unaffected.
> - __ttm_pool_alloc() honors the policy per allocation:
>    - PREFERRED allocates from the single node and may fall back.
>    - BIND tries the mask nodes nearest first from the local node, with
>      __GFP_THISNODE so it never leaves the mask.
>    - INTERLEAVE picks the node for each chunk from its page offset,
>      scaled by the allocation order as core mm does for large folios.
>      If that node is short, the other mask nodes are tried nearest first
>      before the order is lowered.
> - Pool caches, accounting and the shrinker are already per node. Free

That is true for the TTM page-pool shrinker, but the pages this series
places on a node are reclaimed by the xe BO shrinker, which is not node
aware:

  - Both xe shrinkers are registered with shrinker_alloc(0, ...).
    shrink_slab() passes the node being reclaimed in sc->nid, but
    xe_shrinker_count() and xe_shrinker_scan() ignore it. The count is
    device-wide, and the walk takes BOs from the head of the per-priority
    SYSTEM/TT LRUs, whatever node their pages are on.
  - Backup is per tt. Once a BO is picked, all of its pages are backed up,
    including pages on nodes that are not under pressure.

So when one node is under pressure, the shrinker may free memory on other
nodes, while the BOs bound to the pressured node stay where they are. On
restore, xe_ttm_tt_populate() re-applies the BO's policy, so a BIND BO
comes back onto the same nodes. Reclaim there can then run the shrinker
again, with the same node-blind selection.

I don't think this has to be solved in this RFC. Could the cover letter
and the uAPI documentation say that BO reclaim is not node aware, though?
And is NUMA-aware BO reclaim something you plan to address, or would you
rather leave it to a follow-up? I can follow up with the detailed
scenarios and some thoughts on per-node counts and selection in the
shrinker.

Thanks,

G.G.

>    now trims every over-limit node instead of only the pool's default
>    node.
> - dma_alloc pools cannot honor a policy and return -EOPNOTSUPP.
> 
> Why a policy in ttm_operation_ctx rather than one ttm_pool per node in
> the driver:
> 
> The NUMA placement is a property of each allocation, not of the pool.
> TTM already tracks pages per node (per-node LRUs in the pool caches,
> per-node shrinker, per-node cache limits). Carrying the policy in the
> operation context reaches populate, restore and backup through the
> existing TTM helpers, without a second NUMA aware entry point.
> 
> One pool per node in the driver does not cover this:
> - INTERLEAVE spreads a single BO across nodes, which a pool bound to
>    one node cannot do.
> - TTM core helpers (ttm_tt_restore(), ttm_tt_backup(), pool debugfs)
>    all use the device pool. The driver would have to bypass them for
>    populate, restore, backup and free.
> - For dma_alloc pools, N pools mean N separate page caches that can't
>    share pages.
> - Every TTM driver that wants per-BO placement would have to duplicate
>    the same per-node pool handling.
> 
> amdgpu already creates one pool per memory partition only to select the
> partition's node. It is converted to the operation context with
> PREFERRED, after which no caller needs a per-pool node, so the nid
> argument of ttm_pool_init() is dropped.
> 
> Changes since v1:
> - v1 added ttm_pool_alloc_node(), ttm_tt_restore_node() and
>    ttm_pool_restore_and_alloc_node(). Christian asked for no secondary
>    NUMA aware path, so the placement is now carried in struct
>    ttm_operation_ctx and reaches the existing TTM helpers.
> - Thomas asked for the interface to extend beyond a single node to the
>    other mempolicy modes, so the single node became a policy and a
>    nodemask, grouped in a numa_info sub-struct, adding BIND and
>    INTERLEAVE.
> - The Xe UAPI moved from the DRM_XE_GEM_CREATE_SET_PROPERTY_NUMA_NODE
>    property to a dedicated mempolicy extension, plus a device query for
>    the supported modes.
> - amdgpu converted from per-partition pools to the operation context,
>    and the nid argument of ttm_pool_init() removed.
> - Per-node cache limits enforced on free.
> - GEM_CREATE extensions are parsed once before BO creation through the
>    existing extension tables (Matt Auld).
> - NUMA_NO_NODE is kept unresolved for alloc_pages_node() so memoryless
>    nodes still fall back to numa_mem_id() (sashiko).
> 
> v1: https://patchwork.freedesktop.org/series/177437/
> 
> 
> Himal Prasad Ghimiray (11):
>    drm/ttm: Add NUMA placement policy to ttm_operation_ctx
>    drm/ttm: Add TTM_NUMA_POLICY_BIND
>    drm/ttm: Add TTM_NUMA_POLICY_INTERLEAVE
>    drm/ttm/pool: enforce per-node cache limits on free
>    drm/amdgpu: Use ttm_operation_ctx numa_info instead of per-partition
>      pools
>    drm/ttm/pool: Drop the nid argument from ttm_pool_init()
>    drm/xe/uapi: Add GEM_CREATE host NUMA mempolicy extension
>    drm/xe/bo: Carry a per-BO host NUMA mempolicy
>    drm/xe/uapi: Wire up GEM_CREATE mempolicy extension handler
>    drm/xe/uapi: Add device query for supported host NUMA mempolicy modes
>    drm/xe: Implement the host NUMA mempolicy device query
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c   |  78 ++------
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h   |   1 -
>   drivers/gpu/drm/ttm/tests/ttm_pool_test.c |  10 +-
>   drivers/gpu/drm/ttm/ttm_device.c          |   9 +-
>   drivers/gpu/drm/ttm/ttm_pool.c            | 221 +++++++++++++++++++--
>   drivers/gpu/drm/xe/tests/xe_bo.c          |  12 +-
>   drivers/gpu/drm/xe/tests/xe_dma_buf.c     |   4 +-
>   drivers/gpu/drm/xe/tests/xe_migrate.c     |   8 +-
>   drivers/gpu/drm/xe/xe_bo.c                | 229 ++++++++++++++++++----
>   drivers/gpu/drm/xe/xe_bo.h                |   6 +-
>   drivers/gpu/drm/xe/xe_bo_types.h          |  24 +++
>   drivers/gpu/drm/xe/xe_dma_buf.c           |   3 +-
>   drivers/gpu/drm/xe/xe_query.c             |  23 +++
>   include/drm/ttm/ttm_bo.h                  |  37 ++++
>   include/drm/ttm/ttm_pool.h                |   4 +-
>   include/uapi/drm/xe_drm.h                 |  79 ++++++++
>   16 files changed, 610 insertions(+), 138 deletions(-)
> 

