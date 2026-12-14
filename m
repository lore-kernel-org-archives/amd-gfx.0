Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE98606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c4vTQeQq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16E8A10F685;
	Mon, 14 Dec 2026 13:55:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D48010E18B;
 Mon, 14 Dec 2026 07:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797234522; x=1828770522;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=DzrQm4ZHBtaaVQ7D6oenhaX9uySGVXF6f4K42yGFAdA=;
 b=c4vTQeQqLL7Z4j90HQQrzweIQHVEDNylnKF748ldpH9WGEuNpRMz9SIV
 St7P55e0btr1ukT7K/SZIVcUUBuakgTvpmdqD9laIsuS8n/q1X5MLSKdP
 /prgMpPMISssQRBsul6jO/VAnHgJf85DlVnMj4YBWmEvb7LDbHhxCJZP5
 J5SQVJojToxOvBB7bMcDHIcymhZ3Mik+Wm+zzfRB2MEzCFggali2sWRW/
 hOhUTYpTFuStqTxt3vXUNXr9mQ1e6P6qog8PpRrn0k1iBVLN3/+wjkLxy
 ErNgllJk9oUSd934QuTToSJcGEXp1K1cdFduH8Kh9RJMXIdDELsUvIq3m g==;
X-CSE-ConnectionGUID: Hi5z7rJGRai5ORmScD04JQ==
X-CSE-MsgGUID: /UeBwVquQ7SFKCRH5xMfbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6219021"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6219021"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:48:41 -0800
X-CSE-ConnectionGUID: vSabC2IcQCq6yAdepXezWw==
X-CSE-MsgGUID: 1yUecwE0T7WLUWM0/kFqgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18192071"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:48:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 23:48:40 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 23:48:40 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.3) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 23:48:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fdkQcAHTtp5qKVZ7SqGK8eyY5GACsT6OfEJ0p6+P4JTrKQ58qPUDXwQRBTJ58wy9TXhGYw8P8iPm2EFAOmI9pUqWHeo5B+86lRQlDhZCCimdXrIz/rAKEfVI6jprZCXCqj3doj1GwTkZ+0m/EBr7T8EQqrAnzGKZQ6pLyIRjPD/2xhb5ZbDfVZ3YcH1ebtwM4YBIGY9vJtHTgiO95FWFOiCCeKEx+ppz2gMjM2o5E8vSlZRE2klKUBfVFzElsUPIpoyT9bMbTfDWjC2t6JdV4GG5wNXE6maEjEqcJycGrpkzDjRgHuhRpJU+LXlv8/QZjMWZ/CpdqxdHhZv7IzqKVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DzrQm4ZHBtaaVQ7D6oenhaX9uySGVXF6f4K42yGFAdA=;
 b=mTiZEAdAn9RD0gQt3hsasxpEpkb3h1t6DgvRSgKRnP+9yB8MJYz0jNS/VUMFdtYQ5ssv2BYPS1ksoRM/UFQRy6yn1xpcLGaVgZCNnblSIxuSG1n5NF7vtsMLfdHll9Yq8JmG5PRwlyLA5MTyhPsvnQ0E4xAWhnS1XF3XfsDX3ypAVXFnvp9FzxHudNbFR6rIIIO3dB5CAG6BPVsx/DYmR5RYMBMGlScBkz6iWKNvXfZmCUGNgQlP71hNC3m3iizDY+rCTf+/A8KKwvRlw8QXyEIUCUlJQEUwoO0JldW5RE85q3m749ft9veJhPUnSM2yhwR6rfe4gkshF8L1hLGKSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28) by PH7PR11MB6450.namprd11.prod.outlook.com
 (2603:10b6:510:1f5::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 07:48:32 +0000
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9]) by PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9%8]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 07:48:31 +0000
Message-ID: <284109d7-4d8e-4b65-b9dc-8ebc47e6ed89@intel.com>
Date: Mon, 14 Dec 2026 13:18:15 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v2 00/11] drm/ttm, drm/xe: Per-BO host NUMA memory policy
To: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <natalie.vock@gmx.de>, Arunpravin Paneer Selvam
 <Arunpravin.PaneerSelvam@amd.com>, Huang Rui <ray.huang@amd.com>, "Rodrigo
 Vivi" <rodrigo.vivi@intel.com>
CC: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, Matthew Auld
 <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>,
 <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>
References: <20261124062123.2431244-13-himal.prasad.ghimiray@intel.com>
 <89140524884c07c439fc9bbe030c3984f3a3bb2f.camel@linux.intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <89140524884c07c439fc9bbe030c3984f3a3bb2f.camel@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0114.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a7::17) To PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PPF67C992ECC:EE_|PH7PR11MB6450:EE_
X-MS-Office365-Filtering-Correlation-Id: 37b72fec-9722-4fe1-f52b-08df59b6a5f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|56012099006|11063799006|5023799004|4143699003|22082099003|18002099003|261102123227099003|261102124527099003|261026140227099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261009221727099003|261009220027099003|261009221227099003|261009223327099003|261009223027099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: sRyuslccnM4imkIrKSUtgWih4xLe0A4BmP9yDyeV1tMtv0rIjzgmjHtpb3fWQWKv22ICxk4fh4px2b9KtTAzURFALWTPYnUeAikH47i3svlxyMorSY9mcQUs/EQkdCu3AcKKtB8oboKwgdL13mYUOxDtgLXaMd+J8ZXQJt9knHy1nwMCyE00v0ZeCq/lK2D2FKug9P8cUqxFlhS34b/tGYarU3Ea/hTkda5v5Q2972eIaoiQ2QWksSIzKPdrsKxMouMX/WpGJuQuiXrgl5lMDBxzGsXwZMp8NBYuYrl3T30sLBQUsfQcC3BQc9gQ5TluUMkoaSH+XZ/KdBCWoLBYL2PGFwPEbHYxr7CsdULVqkYAs9t2iMtIRSvGjp36GpizTJGtxuu6p+U3ncJWpsVXvfODJj0h0ZMxKeUdn2vrRG4VzVUCTXx1qEeRjdQWIGhrguwA5RGM4o8qpbjMp/O5dhsJjfU5zkm7Xbqvw6wuwL84UvMLWltficp7f5gbjho+D7vJREWZ5ImUBQH879mGr+YU9+mkM83r3P+Xh66h4KgyGpswD2NxvOqPG2qA4JEMFU0REzAZTDeBFuDiHSKFvOjPhC9TSKlONf4n68uMobEQTKM3aD7J0gDedrkIPUAd
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH3PPF67C992ECC.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(5023799004)(4143699003)(22082099003)(18002099003)(261102123227099003)(261102124527099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009221727099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009223027099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dXhlS3pUSDBRVDJ4UFFpQmRWVnZIZjg0UlNvd3RvL3lVcWFsSGEraDhqcXZ0?=
 =?utf-8?B?WDJyaVh6MXlDVVBkQkdTVzlyMFJ3NXdOZ0dBcW5tVHltU3pZQXRMeGVsWW5S?=
 =?utf-8?B?a2NYOWcrVHdsRXM3UW0ycllGRWhuZ3hHM29rZ21qR0dQUDVkV1NFS2c2L29z?=
 =?utf-8?B?NzczYmNhQkZqMDJZcTNONlJTL09DbExVYkxxQ1dzeUdFNkVXK0F3N1B1aFEr?=
 =?utf-8?B?Mkt4dk05cmRrTlR0emVHV3E5Zk1PczlzU0pkOTUzME4xRkhPblpmYkorb3gw?=
 =?utf-8?B?VkpUT1E2RDhudC85bm5hNjA3ZGNRMDg0TUlxRzVrMmN6cGtEamRJQTdDd2tU?=
 =?utf-8?B?cnBXMXgwRUhYR2c2Q0hDOEpyZVdwcFBXUkFaSk9IdFphY3FzY0FRa0ZCMG0y?=
 =?utf-8?B?ZS9uYXhibXhlSnVRVnlydlNzWWNWK0tKMHE3S05DaFBuc2svcHd4OFBTWHl1?=
 =?utf-8?B?czNHVzYxNVNYQ2JBTmw5aU4waXJ0ZmVTVmExZjZCbVFEd0lRaGJjelNhT0xJ?=
 =?utf-8?B?UHh6R3FIQnJMWDZHeTZaMHVSZGh3YitLa201RjJGZm5OMnRNRlliODBEUDRV?=
 =?utf-8?B?OEJENU83V3BRZlR4eEF6K0tNalNxTUpmOGdnYUpTWkNxZjcxYWpyNG5UU3pG?=
 =?utf-8?B?eFV4Mnh0d0VPbkR1RityNjlaek5FdGdFRytwdEJhU3I1aFVjRytrNDFRd2Jn?=
 =?utf-8?B?QVpZYWZiZDVDdTlRM2ZGWUkrSG4zbHBkL3FTcTNQaFVydS9uSVJ0Ukl1T2R3?=
 =?utf-8?B?Q1gzV09BUWtPcng3Zzd2bTlDcGNvZzBUcGorcEZFN2JuZEdLMG9WUWJEQ1gz?=
 =?utf-8?B?ZWhwUTVTVjFhclNpeTNGYTU4aFl2QW1UWFM3RzhvRnh1L0ZaR01LWTEycXc0?=
 =?utf-8?B?OVJldWtxTDNselRCK3Y4RzgvUVltWGVzRVhLc09WeEw5VXpnaDdsN1plenhw?=
 =?utf-8?B?TkZJY3BlaVMwM0t5SWRJVjN3bSs2UG9zN0NiMjBPcWdUOHAxQWVuck9WdDJ2?=
 =?utf-8?B?d0UvV2Vpc3BWMk5UZW5JUktUcTFaVlRBTWIyZmhIWHJ5SldYeXRyN1lpQ2M5?=
 =?utf-8?B?L09QZ3JVV21nckxaR0dZVnB1eFNqOVpNRFRSR1NLT3IvNFRWdGx5bFFHRTRE?=
 =?utf-8?B?dmtpQmJKUnJFYzQ4Q3RISHk3dG1jVGJLK2RSR3J1K2prKy90UGtIZmVSOXNz?=
 =?utf-8?B?cDhyZCtxTTE3Z2JiV2M2V2tvQVkyNElROWxOUVBPekNVZWtwbHJnQ0g0d0d1?=
 =?utf-8?B?blM4aStBcWQxcitBWUY2dHd6ZktOL1B2K3hPNG1xMCtIOHhCNHdOSFhaRkVo?=
 =?utf-8?B?TUt4aklmY1N4aTkvNks4NjJXNUVZZnFmdy9QMjZlbVJIbUdrRkh6TWV2UVEw?=
 =?utf-8?B?eHFEODd5S1pvTU1KeG1TMTVLOEc0QnZ3dkpyYTN6L1F6RFl5Y1RUc1VneFlI?=
 =?utf-8?B?V01MUFluOWVCZEhGVVBYVHhpR2psM2RXcmRhUmp0Y0NzT00yNjdHZzUveEJR?=
 =?utf-8?B?SzFhdXlQNklDSjI5YlVSdzMzUlBKY0Q4VkhQZzNtMi9zM2h1L3Z5V3JyRVZQ?=
 =?utf-8?B?MUQ3MFJnMno4bitzcmt2QzU5Ym82YTVRUFNWTnFnYmY2MDhnMGlOaFdJMVRn?=
 =?utf-8?B?YndnTzVvSDBHeXVIVWZZenhqT0VWbDd6eEFxRk9mVENhL0NhQ1c2bnlDTHBL?=
 =?utf-8?B?OTNERHZQWTJ1ejVjY3dpYzZXblBrN2J0TmNFV1ozYXFqS0M3QVcvOFJEcUxJ?=
 =?utf-8?B?bWdQZnJqM0RRUG9TdkI2YmhEcFBweHI0aVRFa3RVd0x2NjNydExQNWI3bWVG?=
 =?utf-8?B?amUrcVJJVXRPeU5JTmFNZU95RTRUa0p4NDFkYWdXWmlWVHZUN3V4MC9wd1Yv?=
 =?utf-8?B?UjkvKzNyTG81Z1NoL0g5QksvL0Q0c0l4TmcxeU1qemU3T3RwTkJudlpTKzMw?=
 =?utf-8?B?ZmVSM0pCRHRwZ2VBWGRTSzBIWnlpMWtCWlUwUGtMRHB4ODF0NVY5S2JnRDBh?=
 =?utf-8?B?di82eTA1VldrY0YzU3dpZ01UOHp6M0VPTXdzVTRMYjlxam1pUERHWTdMMTJm?=
 =?utf-8?B?c2h3anVST2xmTXN5ZWhKKzR3K1pucmRsY0ZxN2lOdFJPb0ZNMFlNU1VmZlRM?=
 =?utf-8?B?RjVmQ1RkWmsyVEovVUFaMC9zYVVhVmhPWDB6SHlvRFN6YkJtcDdwbDJaQm1l?=
 =?utf-8?B?bFZHVTE2M0lOa09xSzRidDdIZkRiZDFZcCt6SHlURFVzNVdTZkZ4QklVdFFX?=
 =?utf-8?B?UGNMUmowdU1ISm9aa2dqbmhvRUQ2OGVwWHlORTBVWGxqL2hMWFB3MlZKM2Mr?=
 =?utf-8?B?RE9ZbVJ4Zk9wTVZhM0c1TGRCT0Vqc0JRWk5wTURlRjQ0dC9JdXYyUGVKMDBo?=
 =?utf-8?Q?CfjfeqTfpqL+0rcY=3D?=
X-Exchange-RoutingPolicyChecked: EhdAJx56Q0u/UBjLTzrCdBzANwt8TSmpOwBUVa781Bi1oCfdDzpWYrUSY0dhCWlzw4ylwEg6s+jzV4v7OCN0fT28l6FieSw5iNoorbSeeNUuhuTPt4s/HcOpR0I30H8ihQRFlIUFgXVODsWiKxd/LFVT8DTTGkB1ojQej2szhFjRraQWWBA3ZU1oIp/NOVWlMvvPdRxbkHx9UeuInHeB0GAA+4oGYj+UEvPDhvZA7iMp9qOXd3Ei1BwweXsYaE4L50fkJ8jyLzfyueelLEyY4DRbv/3w6dXJiiJSzZtlpDEOVGccHcZYWG8uHoih8gBJBiJ8D9xgNvgu27uZ1Pk8Eg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 37b72fec-9722-4fe1-f52b-08df59b6a5f6
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF67C992ECC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:48:31.7240 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9uRdeoYAT+yp4B4nieQAwAEaQ5ZoG6rQzGv6E4z1c387OYDdrqyAcTVJCyL5dsGNlX5goPlQdisKY+PLEotN2xTA04KTsbiDBmustnRIvNM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6450
X-OriginatorOrg: intel.com
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10-12-2026 19:03, Thomas Hellström wrote:
> On Tue, 2026-11-24 at 11:51 +0530, Himal Prasad Ghimiray wrote:
>> The backing pages of an Xe system memory BO are allocated on the
>> device
>> local node (dev_to_node()), or on the allocating CPU's node when the
>> device has none. That is fine when CPU and GPU access a buffer from
>> the
>> same place, but not in general:
>>
>> - On multi-socket systems, and where the GPU's PCIe/CXL link attaches
>>   to a different node than the threads using a buffer, the cost of
>>   accessing a BO depends on which node backs its pages. The device
>>   local node is not always the best choice.
>> - A runtime often knows where a BO should live: the node of the CPU
>>   threads producing or consuming it, the node closest to the link the
>>   GPU uses, or a set of nodes chosen to balance memory bandwidth.
>> Today
>>   it has no way to express that for driver allocated system memory.
>> - mbind()/set_mempolicy() do not help: BO pages are allocated by the
>>   driver, not through the task's fault path, and BO CPU mappings are
>>   VM_PFNMAP.
>>
>> This series lets userspace select a host NUMA memory policy per BO at
>> creation time, using the same vocabulary as mbind(): a mode and a
>> nodemask.
>>
>> UAPI:
>> - New DRM_XE_GEM_CREATE_EXTENSION_SET_MEMPOLICY GEM_CREATE extension
>>   with struct drm_xe_gem_create_mempolicy { mode, flags, nodemask,
>>   maxnode }. The nodemask is a user pointer to an unsigned long array
>>   of maxnode bits, as for mbind().
>> - Modes:
>>   - PREFERRED: one node, best effort, falls back under memory
>> pressure
>>     (like MPOL_PREFERRED).
>>   - BIND: only the nodes in the mask, never falls back outside it, so
>>     the allocation fails with -ENOMEM when they are exhausted (like
>>     MPOL_BIND).
>>   - INTERLEAVE: pages spread round-robin across the nodes in the mask
>>     (like MPOL_INTERLEAVE).
>> - Not attaching the extension keeps the current default placement.
>> - Unknown modes, non-zero flags or pad, empty masks, bits at or above
>>   maxnode, nodes without memory, PREFERRED with more than one node,
>> and
>>   BOs that can't be placed in system memory are rejected with -
>> EINVAL.
> I think BOs that can't be placed in system memory is harmless. Better
> that the contract holds for system placement, "if any."

Agreed. In v3 I'll drop the -EINVAL for BOs without a system placement


>
>
>
>> - The policy is captured at creation and applied whenever the backing
>>   pages are allocated, including late populate and shrinker restore.
>> - New DRM_XE_DEVICE_QUERY_MEMPOLICY reports a bitmask of supported
>>   modes, so userspace can probe support before creating BOs. 
>
>
>> A mode the
>>   device cannot apply is rejected with -EOPNOTSUPP. Further modes,
>> such
>>   as weighted interleave, can be added as new mode values and
>> reported
>>   through the same query.
> This is intended to be free-standing from the last bullet, right?

Yes. It describes the GEM_CREATE extension in general, not only the query.
I'll split it out in v3:

DRM_XE_DEVICE_QUERY_MEMPOLICY reports a bitmask of supported modes, so
userspace can probe support before creating BOs.
GEM_CREATE rejects a mode the query does not report with -EOPNOTSUPP.
Further modes, such as weighted interleave, can be added as new mode values
and reported through the same query.
>
>> TTM:
>> - struct ttm_operation_ctx gains numa_info { policy, nodes }. The
>>   default TTM_NUMA_POLICY_NONE is zero, so existing zero-initialized
>>   users are unaffected.
>> - __ttm_pool_alloc() honors the policy per allocation:
>>   - PREFERRED allocates from the single node and may fall back.
>>   - BIND tries the mask nodes nearest first from the local node, with
>>     __GFP_THISNODE so it never leaves the mask.
>>   - INTERLEAVE picks the node for each chunk from its page offset,
>>     scaled by the allocation order as core mm does for large folios.
>>     If that node is short, the other mask nodes are tried nearest
>> first
>>     before the order is lowered.
>> - Pool caches, accounting and the shrinker are already per node. Free
>>   now trims every over-limit node instead of only the pool's default
>>   node.
>> - dma_alloc pools cannot honor a policy and return -EOPNOTSUPP.
> User-space can't really whether KMD backs with dma_alloc pools, and the
> UAPI is best effort (unless the BIND policy is used). We need to be
> careful how we translate this to a UAPI error. I think it might be
> reasonable to assume that dma_alloc pools allocate from the node the
> device is attached to. But if BIND is selected and it's the wrong node,
> we should return an allocation error?

Agreed, and that matches what BIND already does for normal pools in this
series. 
For each chunk, TTM tries only the nodes in the mask, nearest first from
the device's local node. 
Every attempt uses __GFP_THISNODE, so it never falls back to a node outside
the mask. 
It first tries all the mask nodes without reclaim, then retries them with
reclaim. 
If no node in the mask can provide a chunk at the current order, TTM lowers
the order and tries again. 
If order 0 still fails on every node in the mask, populate fails with
-ENOMEM. It does not fall back to other nodes.

For dma_alloc pools I'll follow your suggestion. TTM will assume the pages
come from dev_to_node(). 
For BIND, if that node isn't in the mask (or the device has no node), it
returns the same -ENOMEM instead of -EOPNOTSUPP. 
PREFERRED and INTERLEAVE are best effort, so they are accepted as they are.
Does it sound reasonable ?

>
>
> Thanks,
> Thomas
>
>
>
>> Why a policy in ttm_operation_ctx rather than one ttm_pool per node
>> in
>> the driver:
>>
>> The NUMA placement is a property of each allocation, not of the pool.
>> TTM already tracks pages per node (per-node LRUs in the pool caches,
>> per-node shrinker, per-node cache limits). Carrying the policy in the
>> operation context reaches populate, restore and backup through the
>> existing TTM helpers, without a second NUMA aware entry point.
>>
>> One pool per node in the driver does not cover this:
>> - INTERLEAVE spreads a single BO across nodes, which a pool bound to
>>   one node cannot do.
>> - TTM core helpers (ttm_tt_restore(), ttm_tt_backup(), pool debugfs)
>>   all use the device pool. The driver would have to bypass them for
>>   populate, restore, backup and free.
>> - For dma_alloc pools, N pools mean N separate page caches that can't
>>   share pages.
>> - Every TTM driver that wants per-BO placement would have to
>> duplicate
>>   the same per-node pool handling.
>>
>> amdgpu already creates one pool per memory partition only to select
>> the
>> partition's node. It is converted to the operation context with
>> PREFERRED, after which no caller needs a per-pool node, so the nid
>> argument of ttm_pool_init() is dropped.
>>
>> Changes since v1:
>> - v1 added ttm_pool_alloc_node(), ttm_tt_restore_node() and
>>   ttm_pool_restore_and_alloc_node(). Christian asked for no secondary
>>   NUMA aware path, so the placement is now carried in struct
>>   ttm_operation_ctx and reaches the existing TTM helpers.
>> - Thomas asked for the interface to extend beyond a single node to
>> the
>>   other mempolicy modes, so the single node became a policy and a
>>   nodemask, grouped in a numa_info sub-struct, adding BIND and
>>   INTERLEAVE.
>> - The Xe UAPI moved from the DRM_XE_GEM_CREATE_SET_PROPERTY_NUMA_NODE
>>   property to a dedicated mempolicy extension, plus a device query
>> for
>>   the supported modes.
>> - amdgpu converted from per-partition pools to the operation context,
>>   and the nid argument of ttm_pool_init() removed.
>> - Per-node cache limits enforced on free.
>> - GEM_CREATE extensions are parsed once before BO creation through
>> the
>>   existing extension tables (Matt Auld).
>> - NUMA_NO_NODE is kept unresolved for alloc_pages_node() so
>> memoryless
>>   nodes still fall back to numa_mem_id() (sashiko).
>>
>> v1: https://patchwork.freedesktop.org/series/177437/
>>
>>
>> Himal Prasad Ghimiray (11):
>>   drm/ttm: Add NUMA placement policy to ttm_operation_ctx
>>   drm/ttm: Add TTM_NUMA_POLICY_BIND
>>   drm/ttm: Add TTM_NUMA_POLICY_INTERLEAVE
>>   drm/ttm/pool: enforce per-node cache limits on free
>>   drm/amdgpu: Use ttm_operation_ctx numa_info instead of per-
>> partition
>>     pools
>>   drm/ttm/pool: Drop the nid argument from ttm_pool_init()
>>   drm/xe/uapi: Add GEM_CREATE host NUMA mempolicy extension
>>   drm/xe/bo: Carry a per-BO host NUMA mempolicy
>>   drm/xe/uapi: Wire up GEM_CREATE mempolicy extension handler
>>   drm/xe/uapi: Add device query for supported host NUMA mempolicy
>> modes
>>   drm/xe: Implement the host NUMA mempolicy device query
>>
>>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c   |  78 ++------
>>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h   |   1 -
>>  drivers/gpu/drm/ttm/tests/ttm_pool_test.c |  10 +-
>>  drivers/gpu/drm/ttm/ttm_device.c          |   9 +-
>>  drivers/gpu/drm/ttm/ttm_pool.c            | 221 +++++++++++++++++++-
>> -
>>  drivers/gpu/drm/xe/tests/xe_bo.c          |  12 +-
>>  drivers/gpu/drm/xe/tests/xe_dma_buf.c     |   4 +-
>>  drivers/gpu/drm/xe/tests/xe_migrate.c     |   8 +-
>>  drivers/gpu/drm/xe/xe_bo.c                | 229 ++++++++++++++++++--
>> --
>>  drivers/gpu/drm/xe/xe_bo.h                |   6 +-
>>  drivers/gpu/drm/xe/xe_bo_types.h          |  24 +++
>>  drivers/gpu/drm/xe/xe_dma_buf.c           |   3 +-
>>  drivers/gpu/drm/xe/xe_query.c             |  23 +++
>>  include/drm/ttm/ttm_bo.h                  |  37 ++++
>>  include/drm/ttm/ttm_pool.h                |   4 +-
>>  include/uapi/drm/xe_drm.h                 |  79 ++++++++
>>  16 files changed, 610 insertions(+), 138 deletions(-)

