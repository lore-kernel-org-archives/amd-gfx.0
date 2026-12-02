Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B945E606A32F
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 16:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RuXAxgRt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B800112344;
	Wed,  2 Dec 2026 16:48:37 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010056.outbound.protection.outlook.com [52.101.61.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E86110E633;
 Wed,  2 Dec 2026 16:48:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sR70VTXYE1utdMzDAknsge8CWPXWjnXHbB4Y7TN5nFstV4PDk5boqQCRtVCFkGZ/BKNM8VlXgC1gnSwxcy1NNdbwQXZOwZWtiitbzsh+mgIBkUreK0p9RYEDMYSEC/GSQj7o4t8almAaN209vCHB5rs91pslLy/Uvtwr9tT/Mz4XTO34/P5iuzBjF3OUk+iSbDxzBepaIWqdLlbABY7WorpBUZOy7HWn1uKfkAbJTZgelcmJQeAcxnYSDtMwojij8DHvupocJmMIQEs8HAnLIvjvOS19n8nfqBkaDRzXRHBBqvMcGcaIPBa6n5dTlAcZcFJMkMpN7xn/bzjc0OHPPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kNm/n/QXwU/+UevLgf3oLpvcWPg/Z5eyQewGJN9MnoY=;
 b=Rkz/H5EuiqykkSeoix/ycYt1ZQKfS+5594zMidhTvnMikl5jKW6jq/7fbtThm4P8eK4gZKkz4fVt5/rTfc5ehR6TkJgWkeiO7V3umik1TZZYkyF/468efa5SZy9kWS/QuA0cFW6XhbsWhLEUvdWK3ohevEQA6VIERj7RBdpei7noY7RcIo5Mjf9+LAE4jvkyC3oJ8P15vS/By9PUfAQa/A/D2TmcTMDiJrRR/6K3d4b7rOG7MYxZuHBWVCE/9PUR2HFQVxgK/QpFv/98moUhr3nzSyvEuCvPpV/H4W6ZYvgrCHZjP0yutvHrWlml92xdq2U6SLEVCQM2WoMHB8C4Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kNm/n/QXwU/+UevLgf3oLpvcWPg/Z5eyQewGJN9MnoY=;
 b=RuXAxgRtn4Ni/QUipiResJ950pssMksz8vcL4lvyIXahM76YGKGXlayqgnighkE6XbzCdelde7kJlgbaTmhupvF3PWEg3JMVKM/NsB+sdVRpWSRKYLO4Cg/94B+5JKD0TKTyaaUuYs7vPVzQop9GqGvuMAZT7ng2NCm+879NS7o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA6PR12MB893085.namprd12.prod.outlook.com
 (2603:10b6:208:601::18) by MW6PR12MB9019.namprd12.prod.outlook.com
 (2603:10b6:303:23f::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 16:48:27 +0000
Received: from IA6PR12MB893085.namprd12.prod.outlook.com
 ([fe80::3f4e:1f38:3db2:270a]) by IA6PR12MB893085.namprd12.prod.outlook.com
 ([fe80::3f4e:1f38:3db2:270a%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 16:48:27 +0000
Message-ID: <2874f787-b781-4ab1-a457-670b56cb6b43@amd.com>
Date: Wed, 2 Dec 2026 11:48:24 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] drm/colorop: Define Gamma 2.4 and 2.6 and its
 Inverse
To: Robert Mader <robert.mader@collabora.com>, Dave Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261119195158.2546927-1-harry.wentland@amd.com>
 <20261119195158.2546927-2-harry.wentland@amd.com>
 <79058ca4-0778-44db-9635-f05e2196e86f@amd.com>
 <11d45e01-7aaa-4bd1-ae36-f3fd54947179@collabora.com>
Content-Language: en-US
From: Harry Wentland <harry.wentland@amd.com>
In-Reply-To: <11d45e01-7aaa-4bd1-ae36-f3fd54947179@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQZPR01CA0075.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::10) To IA6PR12MB893085.namprd12.prod.outlook.com
 (2603:10b6:208:601::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA6PR12MB893085:EE_|MW6PR12MB9019:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b879990-62e0-4585-9c1e-08df50941669
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261102123227099003|261021121427099003|261009221227099003|261009223027099003|22082099003|4143699003|11063799006|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info: i1pAxAJ6Yw5FhpRd47aCzMkaGeroj8DiEAw9t1Y801WtZS/kiSQfhBP7pSrEmt0kosSohN/LKtlKZiOu4L6st69azhAr0r075A1F8dPNVi2PgmNfognl9q8IJeQG/Cqiem9oqrjvfnZKgV6jYfgtd/XPJs7+Nuzxq3oCnbO6boDnseowgCVz9IsNhpJ7IlGl4fNDnwVJ8gIa+q2bIjNagkybsg3+wVhZgCyoZVxtewAW3mLVMtWEapbEMNLLyHTbZOc9Nrg/CA+QsJCthkcjPODnVDVpHPze8pnnBB/Db/8DBJ0ilBaUS0jhGTMwarRiQyiUh8K6IQZBqQcFR+7BuCQX02+Z2vakcT9sJSOH7LXAMq9NZHxIr/c77CJhHoQOU7bK4u+Yqs8euQGf1lzKvnYtCv39CwByOBhQxhZQXSYxrQ14yn3X+IcZhy7py578NBpidh+C2lp+AOey+Eg5y2ckdeFh7wuE57Y0t4ZynK8tBIhG+hFPUvb+jNrynjg1urp0n0XKMn7rRWe1SgjbwQ7/yVCcPZBk0JQ//7rZLbX3egMaHn1An0pmX8Bp2VY/M9gm+2pKX3BtkIq06kSisMeumKHfijonB6kgi2lrBilAF9lKYIbbclTkxIZH2AkuIyt/7gYoPPdEM9MBMHm3NG9RIR4xQTbV56OzH2fFkCE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA6PR12MB893085.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009221227099003)(261009223027099003)(22082099003)(4143699003)(11063799006)(6133799003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVV0bXo0ZGRSOGNFTkxvYnJKWDJLZXFiU1NlVjlCV0RTMk4yOXFEWkVMb2FX?=
 =?utf-8?B?U3M4V1AyelhYcEVXY1pCN0d2c2JyZlBtTmJMekJBakJ6YkcxWEVaSFNhVmpN?=
 =?utf-8?B?NlNqTUpnbWhkSi9mS1NmQXZJRWhiSHdCOTF1YlFTdHhnWStoK21BVFlhczZs?=
 =?utf-8?B?RlNpbFZmOEJteElhYmRVdkorQTRPMWtQQU1Fdm56MGFvWHVLclV2MEc4Z0dZ?=
 =?utf-8?B?c1JBSEdmejJvd0xjMkhpSkhSQnR5YWRwdmtTdkIzdG5vSDAzcE1MN20rNFR0?=
 =?utf-8?B?L1N0VTVuOFRpT2NYclBsRkNXb2Z1V3ZoK2pIYmxJeTkvcGJkKzRlZUVTUDI0?=
 =?utf-8?B?S3FvQjduMW5ZRTNnNGRxT2NsTmxhZEFtQ2ZNdDlhZ09ORVI2Y2lpcW5qcHFs?=
 =?utf-8?B?ZENkRVZIMGFTekpZZlI5ZHRtOW1ibEFpMnJDR0ZUSVVWQUk0UjNzVUNLMnE3?=
 =?utf-8?B?TC9WNlBuVWdLN3RKZTY0Qmhybi9UaTc5Ty9xR1pPNFJzblF0NkJac0JIQ3lS?=
 =?utf-8?B?UnNEamFSNjh6c0JOZ3RmQ3ZCL01zVW5EN1ZaSjhYTTNKUkVveHJUZUJOYVJ5?=
 =?utf-8?B?WkczV2gvQ2dyZ1FhSjhhZHBrbStjLzE2NlRtZGM1L2Y1bm1NM0NGc2krTU91?=
 =?utf-8?B?UCtzSysxMnB3aVNWK2dPRjZMUzJSSUZXMm1UY2VFellWZHNOci9tTzFKOU8x?=
 =?utf-8?B?Z0RNMnlVQ0VKL2F3WjlKU0NldnVJZEd6ZnY1VFVORnFQRm1OaUZnUE5neXJ2?=
 =?utf-8?B?TUFUYlhQRndyTkFoUWpkSkdrSTVtWFJsYW1PS2p5R3VNZVJ1WjZFbnRhV0R1?=
 =?utf-8?B?ckRWdDdsRWp0UnlJQk4xSHFSVzhoVkE0Rk0xcnhWdVRoV2duZHRjUHMweVVj?=
 =?utf-8?B?UVhTY2dnc0hxNXFIVEd2amQ1M3lCRlI4QS9jZHFnZFlZTzRMcjY3SWVJQy92?=
 =?utf-8?B?MDdlVWEyOFl1OUpSWVd2TVZ5MmUrZ0V6cVBrVlBSWitmVStId1VSeUN0Ymwz?=
 =?utf-8?B?VnZ3NGZNL2RBVlFVbU8wSUN1NGZmMGp1TUJ1YmhUZzZodHV4YXRDbXhiZ1ZT?=
 =?utf-8?B?TVJBcy84cENmbUNTV1cwb1RhUjFhVVlhOWJsY1daT2VBMktOaXlBeU5RT2ts?=
 =?utf-8?B?TDJyUFR6d2ExcU9WaldnN2Via1NiYXRZdFltNU9Ka1FYZG4zWkp3aERwaFA1?=
 =?utf-8?B?UjhxS241VEdlck54ZUtXalptY29KaW1BZDNMMHRvYStDaXMxSTQ3ZHErTUVn?=
 =?utf-8?B?SHFFZWdqL0tkRjVIZHhqUlluQzU5Y290Zys0ZVR5QUh5V0xHR1pISUYxY1F6?=
 =?utf-8?B?Y3NQQURFOGJaeVR2VElEeGlHMFYxdFpJSTU4d21hRnE3cHVRSGlzWFRmcVpy?=
 =?utf-8?B?eGtpeVpJajZIMmhtTktOWHk1aEpYSkJydjJVTGpzajlodjJGZTV5YitSZEtX?=
 =?utf-8?B?S2tQQjAzQzFOaXlOV3BNUTIyNXhldFdrOFZtSWp6MVZHTGRGcVRpajhrZkpM?=
 =?utf-8?B?R25SQzY0LzI3WElhYXNlZStHSy9WV2c0VEZPVmYydUFkSGlXd0JZT2ZIdDAz?=
 =?utf-8?B?MGNQZ3dmSjA2Nk1ZeDZPcEpvMHIvMzA4WDQwQTZkMm15NlUzaXZ1YWkxRGRC?=
 =?utf-8?B?ckd6K2FubS8xZklwd01aSEwxeHMyYjg4TmJOUXIzeU5KSldybWxLM3JjeXk5?=
 =?utf-8?B?ZGx6QUNhZkQ2SDNkSWpjTGprd3pJM2NEMFp0YVpKZEM4YXF0SzBvb29IbUIy?=
 =?utf-8?B?dldISjVWSi9QeUZwOXZkMmtwbDAxelRIdDJRNUx4R0o5Q1BHem1yYVlCdy9h?=
 =?utf-8?B?RzBzWGNiTUk4OGg2M0Rib2ZMSEZxZmE4ampIL2o3ZWIrOUIwT2ZyK2o1Rk1j?=
 =?utf-8?B?WUFiU0FDQ0xwU1IzNG5uOC8velNVZFhlZFJkZk81ZzZjbzAxNUVoSGN0WTc2?=
 =?utf-8?B?ZHNQSUFFdVhEckRBRk5QckwxbE00djhFdllwRXlOTkxrcWsyeXBhc0wxdFg2?=
 =?utf-8?B?dUJGdmljekdGd1VYb05ldmIvT3ArNkxhZjBod0dIbWJjbXNGVW9WanZCeWtm?=
 =?utf-8?B?bEg4TVQwTi83MkFqazMwMWdUVjFaOElwRnBOdGpwSWRJM211VjVLRjRMc0ZI?=
 =?utf-8?B?ZUYzTGEvKzJDNUJaOGdBaVhVSzhnczlVdlo4TEdBeUtDWC9EU0hla3NTQ1Fk?=
 =?utf-8?B?VWNWZFN0bVNvU1ZteHozWUxDdGtud3FOZ25kc3BUOHhhaGpYVWJIMmxrZFZp?=
 =?utf-8?B?RlBmWmtzYUFnVGZNQXZQUS80eGZjd1A5Vy8xT21LVHY0MC9TYjUxR1NxQ2JZ?=
 =?utf-8?B?MDY2OHF4UmU4Z28yUEVjY3dvMEhyRXRsS2tHRE5nY2JqT3RrUWNHUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b879990-62e0-4585-9c1e-08df50941669
X-MS-Exchange-CrossTenant-AuthSource: IA6PR12MB893085.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:48:27.2304 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ld5lVA/kU2hbxv04uXoQJj4enTNbnLCA+lzb4PE0PAwFYGgb9D+X4+22aIf5StBtGT0wdSazExuKmaDlKXLGQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB9019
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



On 2026-12-02 05:29, Robert Mader wrote:
> Hi Harry,
> 
> On 30.11.26 22:16, Harry Wentland wrote:
>> Dave, Simona, any objections to merging this via amd-staging-drm-next?
> 
> one minor concern: I hope to still submit the VKMS implementation for 
> gamma 2.4. So I'd need the commit here if possible.

Any objection to merging this via both drm-misc-next and 
amd-staging-drm-next then? Or should it go to any other tree as well?

Harry

> 
> Regards,
> 
> Robert
> 
>>
>> If not, could I get an ACK?
>>
>> Thanks,
>> Harry
>>
>>
>> On 11/19/26 14:51, Harry Wentland wrote:
>>> Add new 1D curve colorop types for the Gamma 2.4 and Gamma 2.6 power
>>> functions and their inverses.
>>>
>>> Signed-off-by: Harry Wentland <harry.wentland@amd.com>
>>> ---
>>>   drivers/gpu/drm/drm_colorop.c |  4 ++++
>>>   include/drm/drm_colorop.h     | 39 +++++++++++++++++++++++++++++++++++
>>>   2 files changed, 43 insertions(+)
>>>
>>> diff --git a/drivers/gpu/drm/drm_colorop.c b/drivers/gpu/drm/ 
>>> drm_colorop.c
>>> index 682fcc651525..d62153fd9c71 100644
>>> --- a/drivers/gpu/drm/drm_colorop.c
>>> +++ b/drivers/gpu/drm/drm_colorop.c
>>> @@ -79,6 +79,10 @@ static const char * const 
>>> colorop_curve_1d_type_names[] = {
>>>       [DRM_COLOROP_1D_CURVE_BT2020_OETF] = "BT.2020 OETF",
>>>       [DRM_COLOROP_1D_CURVE_GAMMA22] = "Gamma 2.2",
>>>       [DRM_COLOROP_1D_CURVE_GAMMA22_INV] = "Gamma 2.2 Inverse",
>>> +    [DRM_COLOROP_1D_CURVE_GAMMA24] = "Gamma 2.4",
>>> +    [DRM_COLOROP_1D_CURVE_GAMMA24_INV] = "Gamma 2.4 Inverse",
>>> +    [DRM_COLOROP_1D_CURVE_GAMMA26] = "Gamma 2.6",
>>> +    [DRM_COLOROP_1D_CURVE_GAMMA26_INV] = "Gamma 2.6 Inverse",
>>>   };
>>>   static const struct drm_prop_enum_list 
>>> drm_colorop_lut1d_interpolation_list[] = {
>>> diff --git a/include/drm/drm_colorop.h b/include/drm/drm_colorop.h
>>> index 224fae40ed2b..5c4c763da83e 100644
>>> --- a/include/drm/drm_colorop.h
>>> +++ b/include/drm/drm_colorop.h
>>> @@ -126,6 +126,45 @@ enum drm_colorop_curve_1d_type {
>>>        * The inverse of &DRM_COLOROP_1D_CURVE_GAMMA22
>>>        */
>>>       DRM_COLOROP_1D_CURVE_GAMMA22_INV,
>>> +
>>> +    /**
>>> +     * @DRM_COLOROP_1D_CURVE_GAMMA24:
>>> +     *
>>> +     * enum string "Gamma 2.4"
>>> +     *
>>> +     * A gamma 2.4 power function. This applies a power curve with
>>> +     * gamma value of 2.4 to the input values.
>>> +     */
>>> +    DRM_COLOROP_1D_CURVE_GAMMA24,
>>> +
>>> +    /**
>>> +     * @DRM_COLOROP_1D_CURVE_GAMMA24_INV:
>>> +     *
>>> +     * enum string "Gamma 2.4 Inverse"
>>> +     *
>>> +     * The inverse of &DRM_COLOROP_1D_CURVE_GAMMA24
>>> +     */
>>> +    DRM_COLOROP_1D_CURVE_GAMMA24_INV,
>>> +
>>> +    /**
>>> +     * @DRM_COLOROP_1D_CURVE_GAMMA26:
>>> +     *
>>> +     * enum string "Gamma 2.6"
>>> +     *
>>> +     * A gamma 2.6 power function. This applies a power curve with
>>> +     * gamma value of 2.6 to the input values.
>>> +     */
>>> +    DRM_COLOROP_1D_CURVE_GAMMA26,
>>> +
>>> +    /**
>>> +     * @DRM_COLOROP_1D_CURVE_GAMMA26_INV:
>>> +     *
>>> +     * enum string "Gamma 2.6 Inverse"
>>> +     *
>>> +     * The inverse of &DRM_COLOROP_1D_CURVE_GAMMA26
>>> +     */
>>> +    DRM_COLOROP_1D_CURVE_GAMMA26_INV,
>>> +
>>>       /**
>>>        * @DRM_COLOROP_1D_CURVE_COUNT:
>>>        *
> 

