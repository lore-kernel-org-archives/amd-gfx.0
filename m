Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AB7606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 22:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p7KPGW/y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33E8510EAAD;
	Wed,  2 Dec 2026 22:22:42 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011048.outbound.protection.outlook.com [52.101.52.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D69D010EAAD
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 22:22:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aFLCHAl1PBram4YBJHKU38+GO6MA8L7SVbiG7xlhgYtJN68BT5SNQrNyREWbaTG/LeEqZLvdFzO2oszUWtUWvCiiRNeMgloqJQtqc0UJbgRnaW5Y3pEtI7KVCQ/kaDQHNg46D8r/TeSsODiT+3QZN9DhQwV/F0xIXTup0KhxBr8YbrKP2O0zV3zmGZ6JEKSrcMHK0uAMWLdzg6gIgYf8dI26VUxWBLYyK7TcpcmK4SoBiug6OP4z2V370KYC1dRbIRbDij390aFiNjGt+zpLvUbVxZceaz3o9uSMHq0N2mly9oc+Ln69QDvtysWXAviO1iMMPN7aV0+1FE2oXgmgUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7bjqSD2nLI5w+81p56dsOf4/NgHwuc3t5ASx1mocFrw=;
 b=pEvmhURJz5XK6SCO4P7NXf9SZuRH9GgyFlYuO/rWdxZI9Y0om7xhVCN37yDNWCLBvMyFnbDG7pTJfM4Oj71yDWkwQ5zpMopcwV3xOjrQZ7OywdjZgPt+nOvIeG9Ug/pEOUOs7cW5sNEy8KKu3ozZJoCICXxqWdv0ihlJfATiYaOdx7s+fgexkdn/i4Och/mM2LHUcW3QI6iegKk0xz4SviSwgBqRuYyr/dHF5eDsP93U687fFE88vkN/bdlbcv8zHM6Apxd3kzTFe/f+O/xJ53bmlcx4BepdOjy2SX7OcGSOFYnpwvktAwDmpVrpAjtCiWkfM9KBNLDFrzxN3xTz/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7bjqSD2nLI5w+81p56dsOf4/NgHwuc3t5ASx1mocFrw=;
 b=p7KPGW/yr0JBAvF8N71C+OhzkAWw8YetN4aTCs1G73I+ZCW3PXZ3jEPE55P8Pg8DKWvU9L3DsK96UM85GJKff8uKOFGVhrqSF/Oxy0TIRCKkYVVyLB/+dsrdpyjiblDAlUZNnDDYHQywZFOtFShPNdQ1gQjkkTHduwkSeMAhf6s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by CH3PR12MB8186.namprd12.prod.outlook.com (2603:10b6:610:129::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:22:29 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 22:22:28 +0000
Message-ID: <6069241d-3815-4cb8-99f2-34a9f0bf4e94@amd.com>
Date: Wed, 2 Dec 2026 17:22:27 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "drm/amd/amdgpu: Use RSMU index and data pair in
 nbio_v6_3_2 get_pcie_index/data_offset()"
To: Jiahao Li <Jiahao.Li@amd.com>, amd-gfx@lists.freedesktop.org,
 Lijo.Lazar@amd.com
Cc: Shravankumar.Gande@amd.com, Ahmad.Rehman@amd.com, Davis.Ming@amd.com
References: <20261123191634.765657-1-Jiahao.Li@amd.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <20261123191634.765657-1-Jiahao.Li@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0448.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10d::22) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|CH3PR12MB8186:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cbdc8e5-0670-440f-e81c-08df50c2c013
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|6133799003|18002099003|22082099003|56012099006|10067099003|11063799006|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 5CjD93BURPn+JM69LEzQDXtSZ2lTGgcPq6QxC6xoum5ofcNuUa+vMvps/bLC0OMwaez2IaP3XjcgXqyRuujVdS1YYh2cT6e40gOvP0O0plM2kbZE4HVR+ugLnmZ5m8f6A8cQumf3zKvBovWAGXt0CRCztjWxO6pluace+zpT720PxlgrecGvWKvt65gixg9Gcsa1xQ6ydEel4pMb5IpVvmRyABFA0I/Ww/sE63AqnPc3IlKS/16W0wG+4MryB0jumZ72RZsUsmdlPNr0IbGwEeCWIcSccyxpvBhYz7O80m2xGm8ajC7CSSl9FMytxpDIn0T95+WJZ7YFX9LWS8by0Lc48tQfA74MRD/4D96OTdJSSiCkmi5tO5Ljr6Iyj83sFHUDzMz5ltS3CkvMUs7QcxT9o4FqQ1EqwzS6Cfunbo5d8iH8SrVH0k8Zrgoq6CPdKfWMSb7g0W/E8K/CEwpvH7gDIaJwSFPAu404aVD63I6SotrQZsURhvEljUYYSSi5muUff6z5vlAX0st6rI60+xxVMoioSQesfB8ZMMYa5B6YOGm3xh7/o/V6lZJqkTTQvuDaTtDAi3rZNzfPmEYhBqqCEjM3LKlgDwbzY8O9I9h7AHhy5UkUJnfxATcbnjOLlVEkK8OVo9ldm/CvhMvBek0T83kzinmS3IjC75dEE5I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(6133799003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WEZOK1NVVytOZ0RtZnkvRFJxRzhZeUQvZHgwdFVDTVJSU3pPMlRZem9wcTFN?=
 =?utf-8?B?OFlnYWpuMFNoNlBqOUZVMk04RmV4a2g2K2wrY05BR3laekRJUnJNQ0lHamV1?=
 =?utf-8?B?Ky9IbWJiM0grUG9jQmMwYXRKWlQ2b3gycFlKM1M1dkRnN2VwVnhZdVRCcXZV?=
 =?utf-8?B?bUtYL24zekVicU9VQWVNc2VGODgwTnk2dkl6UjU0WkdDMzNkQTVubjQ1dzdY?=
 =?utf-8?B?NWhFWmFBakVYZEF4M2xHcVBnTXBnZXh1UUNDU1pxVXViUEdlWDRsMnpYbnhM?=
 =?utf-8?B?Z0o4UkpqWUNDTFdzYTNXNmZoakMvYzAyMk9qNitkb0ZMZGw3dXZCTDl6WCs5?=
 =?utf-8?B?ZTJhbEl6OVUrY3g4aVBnNEFhQ3JFZzJ3aG1aQ2dXQXY3TmZZWjlrUVlNaXFI?=
 =?utf-8?B?M1V3ZTYzVWY1U0Z5aS8wb3ZyVkVZRmNLaEZiNWlVTHV3a3JQM3Jvbm9wZ1Jj?=
 =?utf-8?B?SFZINVJvaU9IZVB3N240RjRybVlCSnZUWEViTjlsL0kvOHBKUmtRcjJYRGEz?=
 =?utf-8?B?cXIwSTRtL0ZwSk9JZlI3OGdFWkZPRHBvRktwanRMWDREc3dKTFZQbWV3U3ZQ?=
 =?utf-8?B?UGNQbUR3elowTnYycDg5ZjR2blJvK0s5UGk2ZmViVlZKT2NWYWxBMnF2b0gy?=
 =?utf-8?B?cXpWc2RiSk9WUVg2a3cvemNtUWt3VzFNR3RnVEFDRnN2NTNvNndLMFRYQU5n?=
 =?utf-8?B?T2NSZENXVUwxenhNTlBwOHFrclc4aWlWRUNqa3lpb0d5YjFacnZLQ3o1cmNY?=
 =?utf-8?B?NzM5bzYzK3hOL0llZVY2VmNDclU5L0JrTEVxaTZ6aGU4WU1Gb1h3QzhiK0dW?=
 =?utf-8?B?YThWREtUcUpUdXFXaWN1WHI5c2xSU0pyTzFKc3dwVEh1YXJLTHhrQVI3Ymwy?=
 =?utf-8?B?Y3hXazl4U3dVQnhyQldCMHZaYkRxN1ZaQXQ4MXVZZk9IZnEyTGEyRk1QclB0?=
 =?utf-8?B?Sm9oOGZVcTloL3ZtOVdXVmU3T3JuaEl4bUR5YXBDNkFHVFlRa2U1L1p6czBn?=
 =?utf-8?B?Z0pmd2dmTzh2d2x0eUNOU1VCK3plVCtTUTlneU1pdXhKR2xkUnNSTGdCbHZ0?=
 =?utf-8?B?UTRqTEdSVkd4OWx6UU1WQUNpRWdIS09uSGhrRVBjUDVEYmZSSy9CY1hzVjRK?=
 =?utf-8?B?VktEMjhLZCtpSEJiUjBMZ2d3dFhDOWN5clpXOG9SN2ExbWVxRzY1czJzZlNi?=
 =?utf-8?B?cm9YdFV5dURKaDd2ZUVHZkJIWklhdnRxY2dOVEVINjd1YStTN3BPaEhvaVlY?=
 =?utf-8?B?SVY3S3lZMmc2YXplbGZRSzZwYW9IcHR1WHdUbTB2elJnejJDRWkrbHdiKzhs?=
 =?utf-8?B?YjVUaXZnNzNkVFdWWTlMclpHaHRPLzlrRit0RmpQb25lRXBneXBqeHZXL1Jq?=
 =?utf-8?B?WWhrUnVRWjFBQXZWam45S1NLSDA1ckpINDFiZkV0YmNrTDBCWGNHUGQ4SVdZ?=
 =?utf-8?B?Z0dpTW8weERRcU54SExtUG1hL1RPdGdMQXVsNVJpS3dXY3RGSmpnZmVQWlN4?=
 =?utf-8?B?bXNxUTBXMyt2eGJkdkdjKytqUnFUbE01VnIvV2VodTFXNDdsTWdWMExkWEFE?=
 =?utf-8?B?cjlpTDE4RVNSZlM5eTdiK1NtbVRmTXBDdEhpMGxVUlZ0bE9sNlIzQ3FERXBE?=
 =?utf-8?B?ZTJ0Z2ZrMTVPOVZ1UmJlclphNjB2UGN5TUlxcENYK2hpSVg4ejQ4OUpuYS9F?=
 =?utf-8?B?QVhZdWloTzBUd283U0I5b20rUGd2YlBodFJJZVV1MWV0RGxDUlM1ZExwdjhB?=
 =?utf-8?B?K3ZuL3R4djlaTkxzSVN3ZzRmaTFUajMvNENMbEZ3bERuUGFmcDN3emg4WTRq?=
 =?utf-8?B?ZEFpNWlaNElsTFQ0N1hadGlBR1pLNWcrRzh5WXpUVWhIOEM3K2x5S3BSblVY?=
 =?utf-8?B?SUVhM3N5dC9sTEgyRy90YWE5aEVjeFRsbm1LZEFOaGppMWxrM3BYTUZSblRk?=
 =?utf-8?B?YVVXNC9GcFNZVHBhWmRGb1BiV1JwLzV1MndkMXI2dUphbTVNK0ZHSVVtMGJn?=
 =?utf-8?B?NVVPbVhqSWRaRWoybWRJSVJhSFBpb01GMnFWeThUTUhTQjhMU1BmdXJFMi9w?=
 =?utf-8?B?OXNOak80VjN6Zy8yYzlFWFNwdXh1VW9md1VVWWNRSEkxV3c0eSs1R3R6V3py?=
 =?utf-8?B?QUQ1d1phclZUejdFa3FGWlJrTWdOSDAydFZZSThpY3Q5UUplcGRWUW5JT2hz?=
 =?utf-8?B?Yml2ZjhkUXp3OU1xVlE3TjNvRWk4Y283V2VpNUVwOVR2WFZSazBrQktqaWFa?=
 =?utf-8?B?dnBnRk00cDhnYWFEOGVtbHFmdmNoOE5XcUNDQzRGbkREVmVmUk9ta3VKbnFr?=
 =?utf-8?B?ZXBwYi9yeGg4Y3p3amVuaTdIaHVPOGk0YTdQYmw1NXNUTVpGMUZWUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cbdc8e5-0670-440f-e81c-08df50c2c013
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:22:28.7906 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +BSlWeyVtCV8IOFDH5go1EaTeJtV2IVAyeERy+9MmARPDIL+Rb6p9gXiVIBmlA/Nf6Ml46VeFQk5bNAp3keKYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8186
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-23 14:16, Jiahao Li wrote:
> This reverts commit e61b299b866e4ff06145a87da304af9a169231f9.
>
> Change get_pcie_index/data functions in nbio_v6_3_2 back to use
> PCIe index and data pair because the RSMU pair is dedicated to tools
>
> Signed-off-by: Jiahao Li <Jiahao.Li@amd.com>

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>


> ---
>   drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c b/drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c
> index 9a5ccc976e11..75477951353d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c
> +++ b/drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c
> @@ -79,17 +79,17 @@ nbio_v6_3_2_doorbell_layout = {
>   
>   static u32 nbio_v6_3_2_get_pcie_index_offset(struct amdgpu_device *adev)
>   {
> -	return SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_RSMU_INDEX);
> +	return SOC15_REG_OFFSET(NBIO, 0, regBIF_BX0_PCIE_INDEX2);
>   }
>   
>   static u32 nbio_v6_3_2_get_pcie_data_offset(struct amdgpu_device *adev)
>   {
> -	return SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_RSMU_DATA);
> +	return SOC15_REG_OFFSET(NBIO, 0, regBIF_BX0_PCIE_DATA2);
>   }
>   
>   static u32 nbio_v6_3_2_get_pcie_index_hi_offset(struct amdgpu_device *adev)
>   {
> -	return SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_RSMU_INDEX_HI);
> +	return SOC15_REG_OFFSET(NBIO, 0, regBIF_BX0_PCIE_INDEX2_HI);
>   }
>   
>   static u32 nbio_v6_3_2_get_rev_id(struct amdgpu_device *adev)
