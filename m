Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6D6606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iUEWnjvY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C16E10E90F;
	Thu, 10 Dec 2026 19:11:25 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013006.outbound.protection.outlook.com
 [40.93.201.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABBC910E73E
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:11:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t55B5HWnfP47u3H3zfr01KpdPJovh7JWbCyWLjdu9sGBeiLZy0bF2tjxuNzAnSRSSISNnDyFJNS3Oyh37U2fgUNX4cKzqiX9l56TMMeT1jhalTNz3e+3hZdp1smshBTv8u1JQ+x8iTSdVJFnmbI8vcwQiPs67qN0TFonwpqcK6rs+ODsov6kH0VBzhYLR4Jcjd50d61ezU6WJeNDO1dGCAcivwr8cxtmrzlPF6Us49QOsYsyzX9GkEAn0r7DHd60/xD8vZ5vYNzOe5x3YIyf9urVhUfBk1VrtARcFIlK4bV/E/v+wqQx9s9B6HCTS4lJ75G8Ywj50QkS48tffpkzyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qri9U4tw1fu2anKMQab/ziCFcrTdv7s8kjXq1on+FxI=;
 b=Ww61LG/0FMVrmXmpJCWU9RQsTqUDctxz9VOGSME5RjrMSPbbdqiK1/u87NzVA3LhEqHRzsliD8fwDD5P3wG5vzs4dvJKqSjQv0Q98YQsGsXZ8YBKpid/+17Fc/AOXUda+Ut3r/J90NKJt3iM+9mPUUMB/F3wBA/ARvZbnxcsEaFecnCtWfqMiSzXzvrbicIgIXHVtfSn2fN1Tc43OgHnjHZc85Os70AcAjuUoxjEj3oP3NO+yhJaVhWplepF+7hQk02k5zghfi4FIaH8Uk5tnIR++wlhNHoad0qjQVXg4SzisKm2RL1QqrXGtQpU0TDVWpmmasmW9lYD9dksbyKySQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qri9U4tw1fu2anKMQab/ziCFcrTdv7s8kjXq1on+FxI=;
 b=iUEWnjvYNSP2PJ4FKQLEPczvG8DkdT81PXfqifqpzC8prSOCHy/p0jjmOKP2qeDGfHCRu37kOHaNfgLFissLUzkSX7+X9yOqIyPzx/wfYz9Vak55Qlwuv/6Rxn3rODMtHxl0ox2mkN176yJIxxZIPsGfQrce7q3gz+cpiiCUZXc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by DS0PR12MB6656.namprd12.prod.outlook.com (2603:10b6:8:d2::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:11:14 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Thu, 10 Dec 2026
 19:11:14 +0000
Message-ID: <78c6b40b-f22f-4ab3-88d9-8fcd156ffb77@amd.com>
Date: Thu, 10 Dec 2026 14:11:12 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/7] drm/amdgpu: Extend amdgpu_ttm_tt_get_userptr() to
 return flags
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, David Francis <David.Francis@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
References: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
 <20261209171337.57970-4-tvrtko.ursulin@igalia.com>
 <65f2a775-ae0f-4ade-b0f9-3a1d99ad214e@igalia.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <65f2a775-ae0f-4ade-b0f9-3a1d99ad214e@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQBPR0101CA0186.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:f::29) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|DS0PR12MB6656:EE_
X-MS-Office365-Filtering-Correlation-Id: 624b9226-cb81-4900-8d1c-08df56f15c05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|4143699003|11063799006|6133799003|18002099003|22082099003|260925022911599003|10067099003|261022115727099003|56012099006|261021123027099003|260925021311599003|261102123227099003|261021121427099003|261026121527099003|261021135927099003|261022075727099003|261021130227099003|261026130827099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|260925021911599003|261022113327099003;
X-Microsoft-Antispam-Message-Info: Dn1uN+VChZwORJZqR2dz541TMM8JTIwoflCAE3amsQb8XFLSWPuRpvJV2Os8olnLxFufe5O1aPipMgGzJGAJdycDYyiNt+t254XxSGtCxt5ta/5l25nb4qUMcfcoKVHCmXMy7FQIV3Yw5B9JYe7PYwl4DFLEaeD4I8qOG5TjXVpj++PFkbV48gRCKMhyb4ugMEd+mNc1LZBoetUFVgZ7KlCnkZOxpOoANDrTKWlmH8w+ZYmBTV4FCProxv/RXqceiL5TTuJ00AIbCxRxGs/A+xOrzg2ep2mmxIdIfznVuja/x0yD5aoAscvAKShZCLqk3Kj1KyEDNXj4TZnzSC2YNAt7QWTaENgbVI/JDfU2TCod/yLkGGCubOUxZ4u/NQ1lmN1vdzSYUNFcuFjGnwfCC921TuehTOqkd5vBy9qhc0Islgmi3YGiAXqL81NXHAksIyew8vgkvPYfeoeZ3UfxPWhYUYUY4qNFoYHeJBI1RR7T1JfcRjeoui9mmNo9IVMAz5DiGraP0Spz3Qro880U/B7U8YygfW0yeQGfZ3S8sbSKVqoIDXHIWcnr4czIjglJAuOj7MtgUNyoMNSx/2pubg3BwI9C7pLq83zjuvbLvL4vdEAMUDg7GYnKAMwpaBgSouSywYKFUZcQf3qi27M0kbc6pSTFxZxqGR4qmoMzS0Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(260925022911599003)(10067099003)(261022115727099003)(56012099006)(261021123027099003)(260925021311599003)(261102123227099003)(261021121427099003)(261026121527099003)(261021135927099003)(261022075727099003)(261021130227099003)(261026130827099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(260925021911599003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dHlIa2x3YUhQUjJ0SXg1VWwzdmtxa3UyRlFqSzFocWxkL0ErTjFvNkRxV0N3?=
 =?utf-8?B?Undtbytmb1VyNUFIVStudElXWSt3SExISVhlRzlSelMyVjNqM2xteXNhejA5?=
 =?utf-8?B?cXFmd3VHOEtnTjhuNUFqWGNMZ0dFc25vdUlkRVhKSUtjblRBbFVDUUtxT2hF?=
 =?utf-8?B?TXB1eDUyblBpZkhKZG5oUVpqVkZaNXJ5cXphZEVtZmMvZjl6ZE5IOHAvMWNI?=
 =?utf-8?B?aDRZZGc2SE1SWkhEa1lMTFdFK1I4Tm9MVE1mTWxtWDNhemp3NmJoZU8zTTlN?=
 =?utf-8?B?dW43YVpYek5ZTnBrV3Ntb2RJQWVac0YvZzZCcnhCQ3ExR1pNaGZBbThuWVlH?=
 =?utf-8?B?QmtKVFpWcE5lOGU0d2VXTWViVml3S1FTMVVucWw3VkpVSVZMUEtWNHo3dU1w?=
 =?utf-8?B?YlR2bEt1R1J0Y0d3WjRyc0RwUmhoVzNQSncrVVpJRndab0xpN0QraFJtUmdi?=
 =?utf-8?B?TEtkMk9ma09ZMGllVnRtTWJ0elYveWZqV1hmZmtNYXFESDYzS1BLWHZiQVhs?=
 =?utf-8?B?ak5CMzduL24xb3JzRkhlZzBjSTVxMWdkbG1oMjFha0M5dUliVTZ2dksxTGVH?=
 =?utf-8?B?UU5ONk9iL2VHREU5VHNCanM3NWh4RVZyd3M5dm52ZmcyVjlBU1JNVHk0VjBn?=
 =?utf-8?B?WFM1Z2I3dy95Sm1HOG1FL3R1eEJqOHRZT0xCSnVJbnRqODNWeUFhaGlOVExO?=
 =?utf-8?B?czFleWhNSjlON0dHVW9pK2dtb3hDb2hYaEl3cWJxTjdwU1FtRFJYL1lQKzFo?=
 =?utf-8?B?aUpCN0lST2llV09lazc1b1pzL2c3RDMwckF3RmNyeEcvSm9jTVZIV3BzRGxY?=
 =?utf-8?B?cmhoTDMzOVVSYnViR3NvczRVYnk3Rm9FWU16cG5UUFdjeFNRbngrRXBUSHVi?=
 =?utf-8?B?VzdaRkFlNG02SDdidk9hZC9BcGdWY2MvYnJRSXJ6RlB4VVBNWGF2aGhXWW9T?=
 =?utf-8?B?QWJXZ29ySTA3dG84Y0hWMWVpWFF2d3JzanQ3eVFVSUQrcFdEZEpsY2JkR01X?=
 =?utf-8?B?R3dEME5sT0wzVTQvSURFb21lSWVPTHRLbXF0M01PRWxSZWNnRXV4SHh4UE1S?=
 =?utf-8?B?QnJSQk5sYTliem9FbEU3SnZjUU90Tlo4RTJSblY2RSt6SjE2YXRxR2dpaXdR?=
 =?utf-8?B?eW50WVg1dy92UUFVVDJ5M3lza052Ujh5aGNKZEJzYXVya3hRTFpzN1Z5emQ2?=
 =?utf-8?B?aHJtZm1Ed1N6SnlvNFRkN1Mwb3BwL2duZ0N3QWd2UnJWM3hHODdVM2dLL3Vu?=
 =?utf-8?B?UHVMQmdlTmFYTEI1eTZLLytud0hZemNVMWNiSDVSblBNS3N4clNlclVWWHVQ?=
 =?utf-8?B?WkJKOURDT01rOFR6dWR3TzhrRzlQQzRGQS9iVzIzSE10M1JyUi9zamtYWDhI?=
 =?utf-8?B?OVQxUE9idW9DV1JVMjg3SjZ6blN3RFJaU2VENW1vdWMwWDBpVWQ2K2dXVGdK?=
 =?utf-8?B?amxkUkFnVVpaVW5JTEpBaVQrUmk2N3VPV0NsaDlvL1NsZ2NFeW9mbHJDbUY5?=
 =?utf-8?B?RlAxRFc4ci8wcFJxdHpmSkcyUGNtWHVaWWE1NTh0TjFJa0RpOTJHdXNQd1pW?=
 =?utf-8?B?YUU5bWdZMmlJa2F4WUxlTXpoQ2FpYnBvQjVkRHJpQVZCNTZaME1Zd0NoNnB4?=
 =?utf-8?B?Q0NKdzBxdlVpYVpiUm93SzdxS1BMOFlneUU0ZmRMWWhkRzQwZnhld3VQR1Q1?=
 =?utf-8?B?TUdiczFlWmJmZVdjaE1SczVvMFBRYkV1dzlRbmcvUVJTbWltVHBBWkl2a29W?=
 =?utf-8?B?UVQzRFhEOWdSbG0veFRSTVdPaUlXd1NpL0pNS2pjcGNGbFc0TWx0VStuaXI0?=
 =?utf-8?B?Z3owLzFsUXRvLzlXbUp5OHdiLzZvVEc1NU9sYXdJYmFrVkU0cHdVZ29GWXZr?=
 =?utf-8?B?Tk51U0pDMzJEMmNiL1F0ckp5eFRJK0VLeEtiei84aWJVd1VkM1RKTHU5NlZR?=
 =?utf-8?B?bHBBcm5WQjcrNExZdmYxMDluYnRXTkY2RVBsUlJqb3ppVlNzNUkrbk9NMm95?=
 =?utf-8?B?TmZITW05YXlQNkJPUkJ1ZUlOYStZbFlpd1JLTld6amRoUS94bXVXM2xCd3Jy?=
 =?utf-8?B?WWhnOU9RQko0WTBYaGxjMHhRcGRUK0V3Y0pqbFRLelBaVi9RelNFbjl5MDYr?=
 =?utf-8?B?a2ZvempaMWYzMXdvT2JJaEQvZFhWVm9ZQld4VGozNm5qUDZZdDhXNXFRZWRm?=
 =?utf-8?B?YkRVdmhialUyenVKTGRzOGJkTzZNMWx2UnpJN2JQcGNkZnVyMXFMYzBNTytm?=
 =?utf-8?B?NDJUbVhnWWxjaWVIRVVRdHV1TDZ2K1NvZXNhdmUwVTlXbFBoTFhyODVEMGhQ?=
 =?utf-8?B?OUxzdmViZklUOTQxK0hYTlRVWmFaMU0xczQ2VkFnMTI3MUpnK0diUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 624b9226-cb81-4900-8d1c-08df56f15c05
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:11:14.2235 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0JwcE8QjXw0yHDV+1sv7Ols9QFeHaPj4fOCr9NVR4Rw5ktD8btsPbLsb3M4UN+b3EVaadTraYbP+A1QsIwl4lg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6656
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-10 12:51, Tvrtko Ursulin wrote:
>
> FWIW given sashiko found bugs relating to unlocked 
> amdgpu_ttm_tt_get_userptr() access later in my series, I feel into the 
> rabbit hole of trying to clean up how amdgpu handles the "is this an 
> userptr" question. There seems to be a lot of confusion there and a 
> genuine sashiko concern that userptr object should never be able to 
> transition to a non-userptr object (existing race it seems). So I will 
> try to convert this, and many call sites, to check immutable flag. 
> Plus replace recording of the usertask with a mm reference.
>
> One question is regarding object internal flags, currently 
> AMDGPU_AMDKFD_CREATE_USERPTR_BO can leak out to userspace via 
> AMDGPU_GEM_OP_GET_GEM_CREATE_INFO. Any concerns if I filter it out? 
> Since I plan to add another internal flag into that "reverse" namespace.

I'm OK with that, but I'm not the authority for GEM APIs. FWIW, it seems 
AMDGPU_AMDKFD_CREATE_USERPTR_BO isn't used any more, so we could just 
get rid of that.

Regards,
   Felix


>
> Regards,
>
> Tvrtko
>
> On 09/12/2026 17:13, Tvrtko Ursulin wrote:
>> Extend amdgpu_ttm_tt_get_userptr() to also return userptr creation flags
>> so those can be queried from a subsequent patch.
>>
>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>> Suggested-by: Christian König <christian.koenig@amd.com>
>> Reviewed-by: Christian König <christian.koenig@amd.com>
>> ---
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c  | 6 ++++--
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h  | 2 +-
>>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 4 +++-
>>   3 files changed, 8 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c 
>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> index 5093317961d1..89ac07d455d9 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> @@ -1315,10 +1315,11 @@ static void amdgpu_ttm_tt_unpopulate(struct 
>> ttm_device *bdev,
>>    * task
>>    *
>>    * @tbo: The ttm_buffer_object that contains the userptr
>> - * @user_addr:  The returned value
>> + * @user_addr: Returned userptr address
>> + * @user_flags: Returned userptr flags
>>    */
>>   int amdgpu_ttm_tt_get_userptr(const struct ttm_buffer_object *tbo,
>> -                  uint64_t *user_addr)
>> +                  uint64_t *user_addr, uint32_t *user_flags)
>>   {
>>       struct amdgpu_ttm_tt *gtt;
>>   @@ -1327,6 +1328,7 @@ int amdgpu_ttm_tt_get_userptr(const struct 
>> ttm_buffer_object *tbo,
>>         gtt = (void *)tbo->ttm;
>>       *user_addr = gtt->userptr;
>> +    *user_flags = gtt->userflags;
>>       return 0;
>>   }
>>   diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h 
>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
>> index 19b2389a65f4..66358e1fdeaf 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
>> @@ -254,7 +254,7 @@ static inline u64 
>> amdgpu_gtt_node_to_byte_offset(const struct drm_mm_node *gtt_n
>>     void amdgpu_ttm_tt_set_user_pages(struct ttm_tt *ttm, struct 
>> amdgpu_hmm_range *range);
>>   int amdgpu_ttm_tt_get_userptr(const struct ttm_buffer_object *tbo,
>> -                  uint64_t *user_addr);
>> +                  uint64_t *user_addr, uint32_t *user_flags);
>>   int amdgpu_ttm_tt_set_userptr(struct ttm_buffer_object *bo,
>>                     uint64_t addr, uint32_t flags);
>>   bool amdgpu_ttm_tt_has_userptr(struct ttm_tt *ttm);
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c 
>> b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>> index 0548834cebab..6adbd6c5c19c 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>> @@ -2126,6 +2126,7 @@ static int criu_checkpoint_bos(struct 
>> kfd_process *p,
>>               struct kfd_criu_bo_bucket *bo_bucket;
>>               struct kfd_criu_bo_priv_data *bo_priv;
>>               int i, dev_idx = 0;
>> +            u32 user_flags;
>>                 kgd_mem = (struct kgd_mem *)mem;
>>               dumper_bo = kgd_mem->bo;
>> @@ -2148,7 +2149,8 @@ static int criu_checkpoint_bos(struct 
>> kfd_process *p,
>>                 if (bo_bucket->alloc_flags & 
>> KFD_IOC_ALLOC_MEM_FLAGS_USERPTR) {
>>                   ret = amdgpu_ttm_tt_get_userptr(&dumper_bo->tbo,
>> -                                &bo_priv->user_addr);
>> +                                &bo_priv->user_addr,
>> +                                &user_flags);
>>                   if (ret) {
>>                       pr_err("Failed to obtain user address for 
>> user-pointer bo\n");
>>                       goto exit;
>
