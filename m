Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6C4606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 21:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vlpL3iwG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74DCF10FCAD;
	Tue,  1 Dec 2026 21:57:33 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012009.outbound.protection.outlook.com [52.101.53.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E570810E384;
 Tue,  1 Dec 2026 21:57:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JLFAvantFg3zo4Lua94Rqvv+2LTsGUxnAacTsricWYbpc/GItpUvDsrxWMbtPjnUKtlAxFjhdwoHt2gy1uh813sY33hrC5TeSM1ZvDyUxkBt8G2ytZdPQXOpk96GcJ2UEM5JkDIrXt1hdjCfwMsAjYc3MbwaySHiRofsDw6Q1/sQm152SabDYYH+Ail8nd9s8MCdkQuYZXb4aEXVev5C5Md2gp9axwdTv78kYOhL7VO8EXnJyOr2U/+fbDgNDYFhksCKWRpJFC0T+rwBJquXJPQ8wprhWOqQnnZhF6nWRKVHN3n3vWC+D6HLsbHxWkCARO4bgAlhGsaHGL+SmOIr3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x44LbYJ4PiBHwqW0HcwZTIBiQlvSMhNWCQ9A7UZ63mQ=;
 b=llA8LFzE3tknZddD9bmm76melLRypAWs03bS3m+RKgQuvmyrh5JA01Mz0pVgVQ0rHreYu05mHhtf6Nl2EW6gURSKtIQwkLg05yLpeQYV0h2SBEz15wt6HLGB77kNH7caHr8lBcu6LXmawVK8BmqObkr6y2nIxZN5GkWkojfhicCEYPdimIZxfPKdiys0nOPH/gaDYc1zwFeEA6Vm4OGUDNZZe1T9HSkoCque/SIAoKfAj2/p3XjtwKfUtYxi7vUqCZfJ+w721Jwbr/1UFPXxSBWW6E7gAxV1+CIvaEueEYnzUsTbjSFNcolTMLsvQW9Sylt53V17hJcSM6kI2+qosg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x44LbYJ4PiBHwqW0HcwZTIBiQlvSMhNWCQ9A7UZ63mQ=;
 b=vlpL3iwGqEuXq4fImVQPMV7G3QqEYoee9DEU7x94bMgVI9vi06F2OwAJvgly0rziwJk5i8GQcZGB6FoucEhNfZbG7WNC7FIQGbodZlzpndmuhf+aIMXjjd2agprNQGBHoYs210HLk3sPqrEbHhh8z9TGhbRUiDoSQhoouAFK7rA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8PR12MB9133.namprd12.prod.outlook.com (2603:10b6:408:188::15)
 by PH7PR12MB6444.namprd12.prod.outlook.com (2603:10b6:510:1f8::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 21:57:21 +0000
Received: from LV8PR12MB9133.namprd12.prod.outlook.com
 ([fe80::d29f:9915:159b:b02]) by LV8PR12MB9133.namprd12.prod.outlook.com
 ([fe80::d29f:9915:159b:b02%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 21:57:21 +0000
Message-ID: <2f9b1eb8-a2fb-4423-a934-06075e5ef5bb@amd.com>
Date: Tue, 1 Dec 2026 16:57:19 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10
 (OMNI13B1) board configuration
To: Mario Limonciello <superm1@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Benjamin Chan <benjamin.chan@amd.com>, King Li <King.Li@amd.com>,
 Caspar Adriani <caspar.adriani@proton.me>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 platform-driver-x86@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com>
 <20261103155313.114347-3-saif.elden.hatim@gmail.com>
 <avMH5glolytc9L86@kekkonen.localdomain>
 <886d2fe0-ac06-407f-b1db-f8d7857282c5@amd.com>
 <aw82MeD7PGx1vsbi@kekkonen.localdomain>
 <515781e5-dd50-476a-bd1a-17624c38cf7c@kernel.org>
Content-Language: en-GB
From: "Nirujogi, Pratap" <pnirujog@amd.com>
In-Reply-To: <515781e5-dd50-476a-bd1a-17624c38cf7c@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQZPR01CA0177.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8b::22) To LV8PR12MB9133.namprd12.prod.outlook.com
 (2603:10b6:408:188::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9133:EE_|PH7PR12MB6444:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c08bd1c-f4b2-4842-2153-08df4ff61352
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261028144727099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: Z7xB3og7sCsyzSx7ToAlr5dwcyOfFueUGRuiKVcTnBmmeNqz/yQ8YWTF4pf/iSTalYJ5X2jnpyRfNz4KIFW6ML5ChskoPM8Xkclz0Xffl8KQORWCJMu6/W7b00G0S+Ct8muiEgcCmHE08Lbt20f/7JMZqxRvsklr+XisrfAlFnmjSQ4+7jEXtBqlTfXF2S3L5vmMrzVZ6miLtdI88r4+CvlH4w0bu+K6ZRBHjrE1eW55t9bUhmRFNEa8EwAldQBSP6/e9ddLX6k7a9AdF5uXXPCapdljLWhkuuHf3wXlpi+1jN7iFErouvOIzAMgB3ZdBnL9jyPupzBj5jadxdqhm/bVlFHkJWqH1wUdlXsX1APu2/G23qhzhISfXjghIFLk7vifGog6gyFjd3/62C5HzPDPEVBjGeMoKDIR3od3tISPQL/Sv30kBxrMg4qUvZV+zM4XC4Ym9y3I9N7ppzaRBl0TFA/EbK1bwlhCC973DBvZK0tulrxIK3IzZjw7WqJnAyoX662ZcTY2Nb4reIis904J8MZZXM3oPhAT+XYgR5AKBP4UwXuJiRLLxvB70zkCkmvFGiq4EfDWeGkLl8dSmRSt79i6TQHRbBIyVrmIHOkXuDW6MQAvfgdDyeB+0dmX
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9133.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L0Y5NzY0cUZXbXRWeE1Ca0wveE1GNGwxamVyU0h3MXBESjV6aUQzN3ZmK1Bl?=
 =?utf-8?B?MzRSQi8zNnFucXlBMTF2VmF2dTZvTklvMnlqMDVqQmZsNWRyT1U1WExGMlMy?=
 =?utf-8?B?ZzRxczhWcTBiWkY4L05SQXh5QjBGbnFHK0RvUHRlaFVtbGdLc3JZVlk3d01D?=
 =?utf-8?B?UWFBcnJZWWR0aTNwU3FJQW1VbUNSUWJzQit3UDgyUmpvSUl0enJYQVBPT1ZM?=
 =?utf-8?B?UWJDQ1BoMFVMNXdMWFBnYmkwd1hHc2JnKzhFc0NwUnBnKzZYUUZiazZTaWlr?=
 =?utf-8?B?L1pZY0N2d1A3c1lqdWk0OG03SmVxOENleS9hMlNadnFqN3RsRlRpbEZCQjcy?=
 =?utf-8?B?d1lrV3BWaW1aTHYwckRhbjdqOEd4dWhPa1A4Uzd3czRVOWhVeTBqVjZLY1Nh?=
 =?utf-8?B?VTY0RWk5ajQydURobTkzNkk3RjljQVZoMmFsN2h3cis2UzJoK3llU3d2dWRO?=
 =?utf-8?B?aksrVjdFZVJYTWRIeDlmWkJJdU42NW1lUU9vdDNqV09ZcmU1R2xiWVFSWTNK?=
 =?utf-8?B?Y01rRU9zSG1wdGM5YnFRZmsyTmRocEg4VnNUUGtZZWxPT3NPV0tMdENBSUY4?=
 =?utf-8?B?QUpSa1JuSjl4OUhtSWY5QllwSVJ6YVRWdTlOek1Qam41T2V3eFVscHhGbG12?=
 =?utf-8?B?V1NzRFUxWDlWNFZWTVpMUGxYWkhRRFlhbWVwMkExWlprTjh6ak1hUVFIQk5R?=
 =?utf-8?B?RTI2dzNCaFhibUVYdnNmVlI0LzBpOXhONXpIaXEyeExWNzB6c0hDNkpocFQ3?=
 =?utf-8?B?TGNQQVE0VXI1bzZMVkYxYzgyVU4zQ2RHYkZzMld0cUFhZW5wM1FXYjFHdnNs?=
 =?utf-8?B?VDhMRUlXT29QSmdjWHk2SlN5blNDdkZVQlhRU1AzeFU1bEJCb2ZZMVZZeHhj?=
 =?utf-8?B?V2tjUlJwSmdxOExDd3hEajdhL2EvYVh4ZGFtVGZXb3VsYVRVYXFiYjZNR0xk?=
 =?utf-8?B?YU9Xek10bW03K2s1b1MvRmhXZ1RRTVBzT2dXQWtIdndVV0Q4RXdIY2h5UnVv?=
 =?utf-8?B?ZE4rYTVqdGU1VWRSdk1WcXFEdXYyeTEreGVXTUtMeW1zMU1XSFpzOEgxOUJo?=
 =?utf-8?B?Wk1vU3BhQlVMN2ZyeTRONFhzNEJCYU84eDVNVlN1ZXZUN2FWazgzS2VsbGw1?=
 =?utf-8?B?bmVobDFkbk9KUllMYjB1WGFrVklOVWV2aDljcFBmVnlMTlZsVU5rbjZHVU1Q?=
 =?utf-8?B?SlRyaDJUdDlmSGZrSzNLYUVYWHZIVDVmVTlGcWkyUXZ2ODZ5MkdLaEMzK1Vi?=
 =?utf-8?B?eTRZMEsvNnl6SkV4NFZpR0ZKYWhuYW9nazdhR0FweWhYWjNZSkpzOG4yK0FL?=
 =?utf-8?B?aUhQRE9IVmNVdi84SmJpQjFOSUhSZ3FITW5KeGVjK0Exa09ielRkeGEvZFdY?=
 =?utf-8?B?Qmt4WHB3cHBKMFdJZmhwSDZDbGRTRGI2Z0RJSm1lN2x2MGdUY3pkQkM3YURJ?=
 =?utf-8?B?SjF2RVNCWmlONURiNVRwbUxkSC9sejN4cjg2WjIxL2ZuRmJnNXZvSnluY3Yw?=
 =?utf-8?B?WVNQaHhEb3QySTR5L0wydTJsYnBBdWRDaW9tVFEyZ1JpaEhpU0RQS1NYRkZk?=
 =?utf-8?B?UER1RHR6YStkcmN0UnArWGQ1TlhXVzNKdXZOY1paWGNrWjg1Z2cxcmpGV3k3?=
 =?utf-8?B?Y3RlU09MZm1oOER3OGsxR1AwRnAyTU1uZEdkR2M1dkc3aFpEZFRPN2NJNVJZ?=
 =?utf-8?B?M2JFUkg5NGRrSjFNTFhWYjFqVDJPMDhJZmZGelFCU3ljNEhOejk1bUlDaWc1?=
 =?utf-8?B?UTUyT1lINlZYR2pZdTJ5ZmdsTkRicktudlZUV0lDaEF0L25OMGFjN1RCeWZp?=
 =?utf-8?B?NzFkblZ2N2ZWS00rRDhzRjZNOFdFSFF1TmRWV05GWUFLK3RiRnREQTZINVht?=
 =?utf-8?B?V1lHTkptemVkOVRTekdwbUNaRVFacDN2OXdPVkFvOXNqR0plZGhPTExNOUpl?=
 =?utf-8?B?eTg3aCtyWnBhZTVldktyNklnYW1KVGdCOFNUbkVSa1hKekZPakVKbEdIcFcx?=
 =?utf-8?B?czBzY0RKMENpL0ZHSklUbGxES2IvTFZjN0thZGJMUDBUQnJqZVkwVUp5N3Vm?=
 =?utf-8?B?aXg3cGxZNDRRQkQvdXFJNkFwR3drNWowTXU4WS9VcXU3cVFRRk1OL2dNZmNo?=
 =?utf-8?B?bW4zeDlpeUN4YkFuRDhsUTlVY1hsT3loaVZyd1RSbkpKYyszTlVsRmVmRk1Y?=
 =?utf-8?B?Q2kzTzB0R1VWbWNMMzBWS0pDM3o1ZUdxSHVGSkRkczZYVjVmN09mVWgzU3JW?=
 =?utf-8?B?aTY3Y1ArQWVJdUQ3SmdhMDVCTGxmTCtUUWNiTzd2SWROSURuMUpQV09NOUxx?=
 =?utf-8?B?ZW1MejFHL2xIeXo3eEtsQjZsSEtDWWszM3VmdnFNY0ZDTUcxU3ZtZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c08bd1c-f4b2-4842-2153-08df4ff61352
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9133.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:57:21.6658 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L/Py8F6FtgQUsk9okbNmfmT6XYvXlhUvboYlHTUGladOCG0rugx+EyRQmVk45d+Hq52l9nwaEMt9gCuCJ93LVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6444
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 4:19 PM, Mario Limonciello wrote:
> Caution: This message originated from an External Source. Use proper 
> caution when opening attachments, clicking links, or responding.
> 
> 
> On 12/1/26 15:03, Sakari Ailus wrote:
>> Hi Pratap,
>>
>> On Fri, Nov 20, 2026 at 03:54:26PM -0500, Nirujogi, Pratap wrote:
>>> Hi Sakari,
>>>
>>> On 11/10/2026 7:02 AM, Sakari Ailus wrote:
>>>> Caution: This message originated from an External Source. Use proper 
>>>> caution when opening attachments, clicking links, or responding.
>>>>
>>>>
>>>> Hi Seifelden,
>>>>
>>>> Thanks for the set.
>>>>
>>>> On Tue, Nov 03, 2026 at 06:53:12PM +0300, Seifelden Abdelmonem wrote:
>>>>> +#define AMDISP_OV13B10_HID           "OMNI13B1"
>>>>
>>>> Any idea who allocates these HIDs? Omnivision ACPI ID prefix is 
>>>> "OVTI" and
>>>> "OMNI" is indeed unallocated. I presume these HIDs have been 
>>>> "allocated" by
>>>> AMD? This is not the first time something like this happens but it 
>>>> would be
>>>> good to avoid it from happening in the future.
>>>>
>>> Apologies for the delayed response.
>>>
>>> Thank you for bringing this up. You are correct that "OMNI" is not
>>> registered with the UEFI Forum. The OMNI5C10 and OMNI13B1 IDs were 
>>> created
>>> by AMD. Since these IDs are already present on shipped platforms, 
>>> they need
>>> to continue to be recognized by the kernel to maintain compatibility 
>>> with
>>> those platforms.
>>
>> Agreed, hopefully "OMNI" will remain unallocated.
>>
>>>
>>> Going forward, we will use IDs registered with the UEFI Forum
>>> (https://uefi.org/ACPI_ID_List?acpi_search) i.e. "OVTI" for OmniVision.
>>
>> Do bear in mind "OVTI" namespace is managed by Omnivision. Only 
>> Omnivision
>> can allocate ACPI IDs in it. If you need to allocate one, then use 
>> "AMDI".
>>
> 
> To that I will say that we have a team internally that manages
> allocations for the AMDI ACPI IDs so we don't end up in a case that
> multiple different products use same ID for different reasons.
> 
> If you don't know them, connect with me offline and I'll introduce you.

Thanks, Mario. Sure, I’ll reach out to understand the internal process 
for allocating unique AMDI ACPI IDs for the new sensor devices.

