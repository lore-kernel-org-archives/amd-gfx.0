Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31244606A33D
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 21:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AUygkjW+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B95710E440;
	Tue,  1 Dec 2026 21:56:48 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012061.outbound.protection.outlook.com [52.101.43.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2003510E440;
 Tue,  1 Dec 2026 21:56:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YZvqrv5OiQDHM1TDKZVbU+bDrOIpIaBwMDCIM22oluJD2tXZkvs4g/QLqnARvgG8D8W5K7cab7OQo4hECU8BOy4vjFwGzICfIvV4+eB6mcmQ7N4bh7XuXFqVtA3xRmWyABSTISQLdoNQgrrwYvY3k+LP89EWxvO+k4el9/uUqvnB7z54Tp3PXYVds9mCp2H074H9qZZsYx90kJyDQRHZxxbJKDpHqeBq/c5qqquKvQ5L4N3kuYaVVRflhPOHwk9Q+rh0HYxkR8tnrtS9x47wXAKmFZqhDN+ngt4gOo4245ZhlB6QG0AtseV0E1uc9QS+9S+4Qm7j978OF6YR1WBRsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V5GSytABD4yWZME1QeE9FK9kqu0uX+0Zd7B3Yahy67g=;
 b=MaDGbgbqkZHjoS5MO5TeOxYnWth8U5Pi7UQoc/LT7IpkcIRZuUdStmJ1yuoZLKVeo1JRc47Ic8Ej0waiTb7ofJo6sDODugcg2hwcS3eLYTnQOhapKDP1nj5JepaeUFcEesjatfDX+5iGuKx1Vsz43rapGtatIf/EQU7LaWx+h6yNd2WY38fgiClgZMmS5vv/oHj2R7BC0pDUc9m9yanvGx57TsFI37N41uFrWnPtkigFNDbF9v7pvvv1ErkeBaadxqUMwQnInAAv/3MHwOYa5ELRXjrHxw2eby/NhAsKmdyjiDGxYAjS4R3yAoggpO+G+24jOOq3i1T8DuSJ3MPM7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V5GSytABD4yWZME1QeE9FK9kqu0uX+0Zd7B3Yahy67g=;
 b=AUygkjW+IqZN37X1FlPTBC8ovaLz6jSmJHfh6QZ40rMqRWg6xAqp0oXBuNUWJXwfhew1NCxjzqQ49ZSGDV5x5TqCGEwEwZkmiIA+lEx1XqYIUjtgepEqEhgloPl61NivLm2sftjteiGae8g27qzikQGpb55C7npdrfqm8XPO0rY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8PR12MB9133.namprd12.prod.outlook.com (2603:10b6:408:188::15)
 by PH7PR12MB6444.namprd12.prod.outlook.com (2603:10b6:510:1f8::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 21:56:36 +0000
Received: from LV8PR12MB9133.namprd12.prod.outlook.com
 ([fe80::d29f:9915:159b:b02]) by LV8PR12MB9133.namprd12.prod.outlook.com
 ([fe80::d29f:9915:159b:b02%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 21:56:36 +0000
Message-ID: <efd61485-2385-4cad-ae33-40a021fc51d7@amd.com>
Date: Tue, 1 Dec 2026 16:56:33 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10
 (OMNI13B1) board configuration
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
 Mario Limonciello <superm1@kernel.org>,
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
Content-Language: en-GB
From: "Nirujogi, Pratap" <pnirujog@amd.com>
In-Reply-To: <aw82MeD7PGx1vsbi@kekkonen.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQBPR0101CA0194.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:67::23) To LV8PR12MB9133.namprd12.prod.outlook.com
 (2603:10b6:408:188::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9133:EE_|PH7PR12MB6444:EE_
X-MS-Office365-Filtering-Correlation-Id: afa1057b-b239-4264-c934-08df4ff5f819
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261028144727099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: eJnGOgglg9YPPbqkacgIEFdM0sHXFbgpuExFO/bvipZ584v+7AAM05fhYiI3324BH3tR65l4HIzFj8PINFlJY+Vm89/gJe7xlIvMYRaecR5FElnguqiS5114KT/cKAZLXe4ve5a1oZETbCT1k2bPfs8Pv2xbAhrMEx0EScOY8rL2u7O8YGNkqkJUv3f2/EfWHnHCi2QgC/vSBliH3MRF8hapzN6FcKxY1YkICTvl3pO4kDVcLIYdCOtP4sLFIGOsMh3yRWR8rGadFhDS4VD1Kr6yZUtE0f8f1H7JT7LkghkNrK1+G98dnVy6huPfFW0Oc9I5kGQ9xdbGeUwmyApKLvSqj/3fnTBnA1iLBAPKO65qpT+ihEKctAmtdqnnaGSNL8YUSRLPIREMxA3hXf1RO/kaIJdc7vDdaEqGvKh5ME4aXp8M1ZoXHcxAwVK03zMFJASlVKJRun14ukdjzvQ9GWVqZhDqZdpym3lEyvRBMC7etXBCHnpU4oMI1Zud3iDq12j28Q768MDMvovLVfio2XolOUynC8qrcab/fRHhIOBMr6dQFKDCPkW6z62sz5/w1/TLN7dYcd7QgbFytypyXa2Voatw4Xx2P5VrqPmnEH2nUSVR2EejcdSuoC7K9aH4
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9133.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SUJSTlFTdkxjalVkYnBsWHlGSk9kRnhoNGZZTTFaSXVHTFdCbTg2bmhvTzZT?=
 =?utf-8?B?WW1rNk5xRG1uS3BFeWN0ZGdFdU1UbDE5b3Nwblg0NEV3N0xoUGI5d0haTWpN?=
 =?utf-8?B?T2t3Q0gvc2gwL1ZQUlJMTFhjYzNuWDVjT3hxRjhzallqakk3M1YyaHBSbnlr?=
 =?utf-8?B?bW8xajJtci9IOWN3OUpsMnNrSzhGZk1qVmJRcGgrTnp1QzkwYTdoQW1VYzc4?=
 =?utf-8?B?UEU3SVg5VnN4TllwY1BBd0kvOXdwM0JFejZUeWZuZWpDQkdMbGoycGE5QW8v?=
 =?utf-8?B?aEs0Z0orWGR4S3BkU0I0WlJZV1BYcGpBd1dzcnlsSXEyQkVTSkp4SHlUZ3li?=
 =?utf-8?B?NkkrdFlmVEwzZVI1amRkQmdTWWRDcVVtQmVDZEljcUNGWitQalFWUlRnOVU2?=
 =?utf-8?B?YlBpZlAxYzk1WklEc21KOGc5MUpZc3cweE14MlVxb2gvZyt2bWNqa05iaW81?=
 =?utf-8?B?c2pvZzNRK3E1YWxONVNZV3ZGM0REbXpZeUgzL21vY3g3RjIwNWJPcHU3bjMv?=
 =?utf-8?B?SDc5V2VpM1pyUUR6QmxwSmRlb05vZ0ZtOUhoT1lLclY3dGxQbGhYQS92a3p6?=
 =?utf-8?B?M1JWZ29vbEhtZGJYVTVVaFl6b2ZrcHdDR0ZhaEFCMGp6d2FkN3FweEFmdENq?=
 =?utf-8?B?d3I5cDBzY0xHTTJ2ZXUvaVRQUjBnWi83Vk9leVJMZStsYVQxVHlHZ3c0aWdU?=
 =?utf-8?B?aGFpdTBGcmZyNlZseUY5UVdlUDZ4MlRZRGJ4QVo1UTd2blZWdGJFdWV1MVAy?=
 =?utf-8?B?UVg2dTF5R1JkbEpIY2dtZW1FQzNZaVl0b3JtS01xdVVvbUxJa1JNRTNtdWF1?=
 =?utf-8?B?aTkrWUU1elM4ZEd3TE15MmgzNEM1MG5WVWp5SmdJdXpKdGNXN1BRWU1IWno5?=
 =?utf-8?B?MDFJU3JubTNrLzgvdWZyQlFwdGl4cDZ1dEtHVGQzVWhkN0VXbXhmaUxraWky?=
 =?utf-8?B?YlhNbXlUNGVxY3cwSU9zdUJOMGZvaGVNY29GSngwVXRGSVRmMHd4NERIQkw2?=
 =?utf-8?B?M1BxTlFxdzdPRVdLNEN3dDNoRkxvc1JXaCtrMk90b3VuVndyL0xYaDVCSDJY?=
 =?utf-8?B?VC94K3pqL0Ftb1ZVamtZMm5VWGZXWk9YWmkyakwrQ1NCVUI2eCtPdHB4Z0lZ?=
 =?utf-8?B?dFBzQXdndWpkSVBpWE9vbmdWN3VpTFFWblRNNEtmV0JCWUFXTGkyZVRHSENi?=
 =?utf-8?B?WTdqYkEyNEE1L1k1eTBFZWtqK05JRXY4L2c2RjV2cVBkTmdlRTF0UFgyUmJE?=
 =?utf-8?B?cS9aUGtKa2tZRFBzd203MDdOQnJnQkZlYnN3Rk82TmhKM1VwU2pVaW1YU2NB?=
 =?utf-8?B?MVVPSVhpaysxeVhPVllBcWdZOFp0dW1rY29pSUFNNlE0SW4vd2JZUHBoVGx6?=
 =?utf-8?B?UU8yU21tUmpGaDdoZytMdTNFWDlsMU9OUDNrT1EzTEY5VzhaK0VPcHBqMzk4?=
 =?utf-8?B?dmZMdFhucTBaVVRrOUlBU3M3Tmd1KzAzUUwwYXZ5dWIreUhJWVJ1aDBrQ0Rj?=
 =?utf-8?B?b1l1US9LTjFtT2huMXRWcFNJMnVXTzFoOGN1MGE2TlNEVFZzSzVWRkp0ZVNz?=
 =?utf-8?B?cHVYZGIyQngySFZOSVdYWEhwUlJlVEYrYWY1bC9PUmQyOFVjQjhCZ0JodHV2?=
 =?utf-8?B?cG1vRzdzRjlPQnNQbGhYWkRPUENXaHRhdlBoOVZTbjdlZ1QyL0JhakZucmo2?=
 =?utf-8?B?NG9rZ1l1dVcvVVhRS1F6VzBlTWIyVjdsWDJSSWRPeTd0Z0QrN05mVnBMSXdq?=
 =?utf-8?B?QlA1S3QzZHBUOWcrcURIRGNnV0dlUnNaanprZ0xLR2VkaEtxczdJRHRBYVZP?=
 =?utf-8?B?UDBGVXp1UUpWRnk2ZFpadm1SR0lielpVdEEwYUdyVDI4dUpmZUdWS21QUWpK?=
 =?utf-8?B?OGU1Zm4xS3VLZHpqdmE4ZjdQdlhER01qdlVOQ0hzZkVFdlpPQ0lJWFprZXRI?=
 =?utf-8?B?amlodzBOeGdFd3A4a0ttVGZoZ0F6MW8yUEVUWkhURG1BTWtPN09Tam11RjJW?=
 =?utf-8?B?eDV3L1BURXBPM29BMUgwdXBKZUh2blo3TDZ5Y0QvNHdPdXNBaVI4VVhvSjFa?=
 =?utf-8?B?M3BIcmxEbmxBNnZZbUpGUTgyek1keWJkak5hMXpEVkhBTEZ4M3c2NytoTWVK?=
 =?utf-8?B?cXBnRXcrbnhaRlltWnJSRE9GNFptNWZaU3Qya29pQlNDRUpPWEZ4MytCN0dQ?=
 =?utf-8?B?UEdENlcrZU4rWUdHVEFMNTk1eEJ2TUNjL1JtbzNnd3lBVzhZY1JOV0NrK2Z1?=
 =?utf-8?B?N2lRelhxVlhNaDBSOTlLV2tPUUJKbHNIY0tuTS9RSUZjenlHNExBVWoxQkIy?=
 =?utf-8?B?bWtQMUMvVjlqdTRFd3poVlV1UURkcHcrUWdsL0JKblVDeUhSS1VtUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: afa1057b-b239-4264-c934-08df4ff5f819
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9133.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:56:35.9654 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PgOkjrRqo7gmD128zqndLbnpnBGVFhlm2oowKMm7Hn5HwRyDQwMdtN98sj0ftoyAOcWWhakKDbAIxGlMUI9MWw==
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



On 12/1/2026 4:03 PM, Sakari Ailus wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> 
> 
> Hi Pratap,
> 
> On Fri, Nov 20, 2026 at 03:54:26PM -0500, Nirujogi, Pratap wrote:
>> Hi Sakari,
>>
>> On 11/10/2026 7:02 AM, Sakari Ailus wrote:
>>> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>>>
>>>
>>> Hi Seifelden,
>>>
>>> Thanks for the set.
>>>
>>> On Tue, Nov 03, 2026 at 06:53:12PM +0300, Seifelden Abdelmonem wrote:
>>>> +#define AMDISP_OV13B10_HID           "OMNI13B1"
>>>
>>> Any idea who allocates these HIDs? Omnivision ACPI ID prefix is "OVTI" and
>>> "OMNI" is indeed unallocated. I presume these HIDs have been "allocated" by
>>> AMD? This is not the first time something like this happens but it would be
>>> good to avoid it from happening in the future.
>>>
>> Apologies for the delayed response.
>>
>> Thank you for bringing this up. You are correct that "OMNI" is not
>> registered with the UEFI Forum. The OMNI5C10 and OMNI13B1 IDs were created
>> by AMD. Since these IDs are already present on shipped platforms, they need
>> to continue to be recognized by the kernel to maintain compatibility with
>> those platforms.
> 
> Agreed, hopefully "OMNI" will remain unallocated.
> 
>>
>> Going forward, we will use IDs registered with the UEFI Forum
>> (https://uefi.org/ACPI_ID_List?acpi_search) i.e. "OVTI" for OmniVision.
> 
> Do bear in mind "OVTI" namespace is managed by Omnivision. Only Omnivision
> can allocate ACPI IDs in it. If you need to allocate one, then use "AMDI".
> 
Thanks, Sakari. We’ll ensure that "OVTI" IDs are allocated through 
Omnivision, while internal IDs are created using "AMDI".

> --
> Regards,
> 
> Sakari Ailus

