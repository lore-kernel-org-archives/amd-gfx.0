Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F98606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 17:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PmUdAshO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BACC610EE0F;
	Fri, 11 Dec 2026 17:12:46 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011008.outbound.protection.outlook.com [52.101.57.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E51310EE0F
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 17:12:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=luI/8TTKX1ZQMwK8oWAI6g/tj1Kz6C735BihC146f2WGAqtCBFcKoipY7dH+JnqiMnpEOJoiNyqFJFo0HAjhRLbg9NDQou+O2oXi2RpR2F+FxQUQaltnfc2r1345+ntQyYV01JmOEMIWl2LntPvvNqKbeNfirrZ+gdkaCXeJ5ytH5KZ3BDiHbvtanPJk7ScirUWAdzJGZPWp/RdlK7XrxgLG6StJNrVGNsqojxs8X34aS64RWl+06ZNxxw++zqjmrbOoMNwaz/8TE+qrR8rbsuQR6irNAaJn+rGL+QU5lRrhV9KWwv8BpYYgM8bDYmIZ4MUlrdbgaD23N0m2TTqD8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2UuRu9bkfn9/d2nT6Ahzw7ZgTvX63N9D1JdkBJivHbU=;
 b=wnLeBrPoLThUVRgnICbV67JaoIfopmT794quHcOjDAQsRbItKrv8fe7MSzNZrtvzTZJd12RxpQaC15IrC2pMbibuaUjo+kaO/rogVatoGuk6sAnXEuD19mm7DDxtRelDeqP1bJR+2zgMrSaJ4y95qptW+4aCCu/tgWeIXU8Z19rYluR3NfmRoz8WwFyo6WLPYg4vNd2hC/u0q8lzEB4pI3HU4H/4R2G6SvGWSwJaO3Wi7CL+iZmsHrX68DHtYX7JP78HosRxUbpnauUl9qp4xHGQ+lPVSZB82/pSmo9afHCOO1ds2iD2w+AyZoFp6gEwje5AkXF9Vh2goiSrIAPw9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2UuRu9bkfn9/d2nT6Ahzw7ZgTvX63N9D1JdkBJivHbU=;
 b=PmUdAshOCxMUm53y9Sj5+jFlGlNcAmF1RFmafvHieQJPowOIlDAAquKmz7JLaDsgVFikevniE60bQFBxGMoMB0tTgBmnieKQZL9Hh9ypTJGIztDRi+N59nBAFXIla8L2z7KprCW+3uBEnTFBI1xMQAGA6YRFmoxY6IIiF+uu2+A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by BL1PR12MB5851.namprd12.prod.outlook.com (2603:10b6:208:396::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 17:12:31 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 17:12:31 +0000
Message-ID: <5505047a-647c-426d-934e-ea5781c4adff@amd.com>
Date: Fri, 11 Dec 2026 12:12:30 -0500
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
 <78c6b40b-f22f-4ab3-88d9-8fcd156ffb77@amd.com>
 <c9611a52-20b3-49db-84dc-ec388446147c@igalia.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <c9611a52-20b3-49db-84dc-ec388446147c@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQZPR01CA0005.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:85::29) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|BL1PR12MB5851:EE_
X-MS-Office365-Filtering-Correlation-Id: b4975996-d2be-4e07-3b24-08df57a9f104
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261102123227099003|261026130827099003|261021130227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022115727099003|261022105027099003|261022113327099003|261022075727099003|261021135927099003|261028144727099003|261009223027099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: eXXygThPWa4Vc/xsdwVGoQjnJq5JEVlHCWi+fusGyYoJAhR6QGYQKsyN6naQl2y4RO/hZ7uwVze/VTZJGzITpvP6oED5AgGOIjG/4i1pi0k/ssbzgMXYmjjDcOTWzk/cNa2c4Rav24HZpqDJREdca+aags1Mz+e8+33dNOkvsvNLvcKdlC2k+QffPbhw9RiaCJkB6sqaS2TFOLNGIroSVzU7sRXiSSH+dr6vXubgnOQ2CRN+nfdTQEjH+EXgHBkSajO0s6rxzp/uC6UsKItUxPjCDXmpp86UMPRc4nmIQb4d5FOVw9quIYf6oKOrM+fQQOWy2XZgDe78fEaNXMSYjTWdb75NX38VnxArWOBHE2tKh8anZa+3UsxXslPx2+0xAag7b5ML0iLUJft6Dce+fNTl3lN66JIxGH9J2u/NXM54GVnLoIyxMZ7PLRKNs9q2hcNuv7agT6dvl/2+3bKj8ugWHl0KbmhFOXUs/WVqz60e/+HXcUnGxZayRSlv0sB9r9r02v4e5JHuSFWr03sgwvf/pVgJGm98u53V33L0xw4xppO8rgVeMPwKn9Tpu2oSLsrXCIkKwAbFvXBQiWeSOia6AZ/VVDG2hdQDQfrZZPJBqdnrMIK4F4N8oPGbkK8b4DIF9WmnoMRCFYuv4e6L7O8a+p1ZDF9ww6tww++HgEg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261102123227099003)(261026130827099003)(261021130227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022115727099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021135927099003)(261028144727099003)(261009223027099003)(6133799003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2o5NWd1UFVwSTVkM2ZSQ1UrNmtkQjhCTVp3WjE4RS9tdFpiSUdRVXdNUDQ3?=
 =?utf-8?B?eG5VT1dIQnU0Z3Evb3IvbkhPZzBydExLQmdMWWNRWVVhOTVUSjBYenRhZGlp?=
 =?utf-8?B?c1FYbktmOUs0cGJ6MVNDNHJOMkQ5RDhVOGpvSUdHUDdETURSSUhKRFJaNXda?=
 =?utf-8?B?bm9YQk40Y20rMzlpMm0wa0E3UXNES3Q3OEpEZFJPVjRwdlRQS1pLSEZOWFdK?=
 =?utf-8?B?K3FyNW1rb0xycEMzNmlCOEtUWE1HTFNhMnpaUTNGMGorUFQ5VGdKZ1NrS2kv?=
 =?utf-8?B?d05OM3l4NlBWSFdwN0F0c3ZLR05ycUU0eDBGYUpKR0JXYkdBMkNDTjE5d3pC?=
 =?utf-8?B?ek16NnREWkZwQVVWQUMyb2l1R2x4N3c3ZENjeEFFT2JFbkEzckNvNzdQUXZ2?=
 =?utf-8?B?cFcvbDVCSFZwZDBmVVBsWmlTRWhlVFNjaEU4NGk2YXNzVWdxT21DMUlUVEVF?=
 =?utf-8?B?YUMyNTVLaEFtK3V3NFI0UjJvYlZlT2t0d2NySEdMYTFDbGFVSmVGaHVzWS8v?=
 =?utf-8?B?TmJqbnVNamMrYzQ0VW5FMEdGdnFnZERXS21aampRYlNtMXczRHlYekxxdXhh?=
 =?utf-8?B?UE5NQkkwV08wK0N0REZjUzhnZ0VmbGZ2OUVlaWtJWDZiTmNGNEtKNVhvYkdS?=
 =?utf-8?B?bkp5eGZuZGJMMXpjVGtOV09MRWdkTU81NUQrQmJzci82Vmd4YVA2V1lONUNs?=
 =?utf-8?B?eS80ZVg0dDBVVGsrcTNmU2J5eDlFaEJ5aUdUUmpQU1B0c0I0bVUwUXpWWFVX?=
 =?utf-8?B?WlRBYng3Mnc3cnNEU3JtbStPdVdKdG9YUDc3bTQyeHF3QVF3dGpXcFd5Y0xm?=
 =?utf-8?B?MTZDdnJzUUZiYkN2dDJxVDZDU2g3MnFaZlkzdWhBVmY0V2NpRjdob1ZjK1Mr?=
 =?utf-8?B?Y2dxT1VkOVErRVM3b2hRTzhRdTZtd0ZPaEc3dThKcnF0OXJobUFNYTFZdVpo?=
 =?utf-8?B?QXRsNjBGakNQUi9Oek1ZRE1aU1dzb3EwVXdMWXhHcVhZaHlPb0ZkdW0zcmNU?=
 =?utf-8?B?ayt0TWdKbnJ3OW5tNlVKa3JyZHg4NVBhMTl0WU53ZDNtWnRDNEVKRXdxeW9M?=
 =?utf-8?B?WkFZKzVNVUtKSEY3WnpBRjhtMll3SnBPUC9BcmtSbWk2clA1WkVvZVVRNXl6?=
 =?utf-8?B?WmwrUTJYcE5paTQ5UGlhaGI5YTIrYXowWlNCZjlCb2YvdlBWcFQyd1NiTVQ2?=
 =?utf-8?B?ZFBDSFl5N3kvVDNhaHV1eXZFQTFKVnlPSHFZNmNzdDZjbVdwT1NDSUpZUEtB?=
 =?utf-8?B?WEpCRWZFaTdPVWdZVlFONjBIZjZHR2M2WHJ5NlJrVEkrOTdJNE4vNlJWRDBY?=
 =?utf-8?B?RnR1UmtmOEIwTHBZUytXbVFBbG8wSDZnYy85cE1iRS9Ea3M3cjlPVVhMNGxx?=
 =?utf-8?B?NCttUk9LWXBNK2Z5ZXB3cWFlNXJFSHk1dytaaDUyWmpRVHM5c2V5YXErWHg5?=
 =?utf-8?B?aTJlMnZ3bmVyNko1eUdnQjhXUFFIMk8zQkc3ZnhKTHY5SG82MGZOYnAyQjRu?=
 =?utf-8?B?Q3RkT00yaXJvcStnRXFzdWZLejBTTDlWR0licGFJREVPQkw1VHk2d0F1eTEv?=
 =?utf-8?B?K3NlOUF0eGFZNFduVVBYN1ptVzVQU2pmQURpeUlLZ3RoSktlMmJQTFBNSWxa?=
 =?utf-8?B?UWYvbUdLeG5oNHVVWkIrS2F2OU9pTFFTelZHaTkxWlVibUVWY1VqTlJ1TUxJ?=
 =?utf-8?B?bVd0YllhNG5BTEh0N0t5WTZ3eGpOWjAzUGlvYUVwM3lQR1BhTUhUTGFPVkpN?=
 =?utf-8?B?WG9CQ3l4NGtBVThlMnhyeTN3T1NOSFhRU3FJU0I4cTlIWFJQaDgzamUxRXlX?=
 =?utf-8?B?Q2QzTThGaTM4SkdoUVFrZy9wOUVpVnJseXBFa3BpbWpuQnh0ZWRTbm50TXBI?=
 =?utf-8?B?QlBTNTVkZFo5MnBjWWMzWVRDNTBpaTkwYkdCdDEvaDZSN3pCRmRNV1FqbGd2?=
 =?utf-8?B?MFVocUN1d29yUk1IQmZGNTI2Y3FTeExta2ZTV1FxcjF1UVpTdXFVTmlPMkhz?=
 =?utf-8?B?U0x2VFZBMkltbDZJeEtac3FQeGhLRnNhQWlaUlpkaTBONUV1V3hnVFhyVEhQ?=
 =?utf-8?B?SjZNS2dkWkcybjlNdHh1cFgwQ1JpKzZmc3Vnaks3bzNUTmhtYm9mU04yMGpa?=
 =?utf-8?B?bWtYYlFvQlM3aWQ3SllOYVNPeG5ualVBRFhGY1hqRElHd0xBZmVoV3ZpMWZM?=
 =?utf-8?B?Vyt1WlNGTmtxRGUyUmdaUnpMcmFjRDhpVmxQN2xhZU1yeTlxRmVKOEVzdm5O?=
 =?utf-8?B?d3V6dXVBbWQwS0Z1RGhlRVNMSURWVEx0Q01kWDhXVGZxY3ZDanpiWUpTRjZL?=
 =?utf-8?B?WnRMdWN5WE0rTm8zWFd5bGpSUWVnYjlnOUxWSHZ3Tkdlb1JxOXZMQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4975996-d2be-4e07-3b24-08df57a9f104
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:12:31.6630 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KHf/cdslFftcBw/VP+fAhEgyTEo89cpkuSHl7YrAycuZQBIa6FI67eU/jGoVqG4Eac3iCJ/BrVgTln2i1/0urw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5851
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

On 2026-12-11 09:39, Tvrtko Ursulin wrote:
>
> On 10/12/2026 19:11, Kuehling, Felix wrote:
>> On 2026-12-10 12:51, Tvrtko Ursulin wrote:
>>>
>>> FWIW given sashiko found bugs relating to unlocked 
>>> amdgpu_ttm_tt_get_userptr() access later in my series, I feel into 
>>> the rabbit hole of trying to clean up how amdgpu handles the "is 
>>> this an userptr" question. There seems to be a lot of confusion 
>>> there and a genuine sashiko concern that userptr object should never 
>>> be able to transition to a non-userptr object (existing race it 
>>> seems). So I will try to convert this, and many call sites, to check 
>>> immutable flag. Plus replace recording of the usertask with a mm 
>>> reference.
>>>
>>> One question is regarding object internal flags, currently 
>>> AMDGPU_AMDKFD_CREATE_USERPTR_BO can leak out to userspace via 
>>> AMDGPU_GEM_OP_GET_GEM_CREATE_INFO. Any concerns if I filter it out? 
>>> Since I plan to add another internal flag into that "reverse" 
>>> namespace.
>>
>> I'm OK with that, but I'm not the authority for GEM APIs. FWIW, it 
>> seems AMDGPU_AMDKFD_CREATE_USERPTR_BO isn't used any more, so we 
>> could just get rid of that.
>
> And I am not an authority on kfd. :) It does set the flag on objects 
> created via its ioctls. Can those objects be queried via 
> AMDGPU_GEM_OP_GET_GEM_CREATE_INFO? If yes then the flag can reach 
> userspace. If not then we could remove it.

It's not meant for user space. It was needed at some point for internal 
accounting purposes. Now that code uses different information to 
identify KFD userptr BOs.

Regards,
   Felix


>
> Regards,
>
> Tvrtko
>
>>> On 09/12/2026 17:13, Tvrtko Ursulin wrote:
>>>> Extend amdgpu_ttm_tt_get_userptr() to also return userptr creation 
>>>> flags
>>>> so those can be queried from a subsequent patch.
>>>>
>>>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>>>> Suggested-by: Christian König <christian.koenig@amd.com>
>>>> Reviewed-by: Christian König <christian.koenig@amd.com>
>>>> ---
>>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c  | 6 ++++--
>>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h  | 2 +-
>>>>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 4 +++-
>>>>   3 files changed, 8 insertions(+), 4 deletions(-)
>>>>
>>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/ 
>>>> drm/amd/amdgpu/amdgpu_ttm.c
>>>> index 5093317961d1..89ac07d455d9 100644
>>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>>>> @@ -1315,10 +1315,11 @@ static void amdgpu_ttm_tt_unpopulate(struct 
>>>> ttm_device *bdev,
>>>>    * task
>>>>    *
>>>>    * @tbo: The ttm_buffer_object that contains the userptr
>>>> - * @user_addr:  The returned value
>>>> + * @user_addr: Returned userptr address
>>>> + * @user_flags: Returned userptr flags
>>>>    */
>>>>   int amdgpu_ttm_tt_get_userptr(const struct ttm_buffer_object *tbo,
>>>> -                  uint64_t *user_addr)
>>>> +                  uint64_t *user_addr, uint32_t *user_flags)
>>>>   {
>>>>       struct amdgpu_ttm_tt *gtt;
>>>>   @@ -1327,6 +1328,7 @@ int amdgpu_ttm_tt_get_userptr(const struct 
>>>> ttm_buffer_object *tbo,
>>>>         gtt = (void *)tbo->ttm;
>>>>       *user_addr = gtt->userptr;
>>>> +    *user_flags = gtt->userflags;
>>>>       return 0;
>>>>   }
>>>>   diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h 
>>>> b/drivers/gpu/ drm/amd/amdgpu/amdgpu_ttm.h
>>>> index 19b2389a65f4..66358e1fdeaf 100644
>>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
>>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
>>>> @@ -254,7 +254,7 @@ static inline u64 
>>>> amdgpu_gtt_node_to_byte_offset(const struct drm_mm_node *gtt_n
>>>>     void amdgpu_ttm_tt_set_user_pages(struct ttm_tt *ttm, struct 
>>>> amdgpu_hmm_range *range);
>>>>   int amdgpu_ttm_tt_get_userptr(const struct ttm_buffer_object *tbo,
>>>> -                  uint64_t *user_addr);
>>>> +                  uint64_t *user_addr, uint32_t *user_flags);
>>>>   int amdgpu_ttm_tt_set_userptr(struct ttm_buffer_object *bo,
>>>>                     uint64_t addr, uint32_t flags);
>>>>   bool amdgpu_ttm_tt_has_userptr(struct ttm_tt *ttm);
>>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c 
>>>> b/drivers/gpu/ drm/amd/amdkfd/kfd_chardev.c
>>>> index 0548834cebab..6adbd6c5c19c 100644
>>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>>> @@ -2126,6 +2126,7 @@ static int criu_checkpoint_bos(struct 
>>>> kfd_process *p,
>>>>               struct kfd_criu_bo_bucket *bo_bucket;
>>>>               struct kfd_criu_bo_priv_data *bo_priv;
>>>>               int i, dev_idx = 0;
>>>> +            u32 user_flags;
>>>>                 kgd_mem = (struct kgd_mem *)mem;
>>>>               dumper_bo = kgd_mem->bo;
>>>> @@ -2148,7 +2149,8 @@ static int criu_checkpoint_bos(struct 
>>>> kfd_process *p,
>>>>                 if (bo_bucket->alloc_flags & 
>>>> KFD_IOC_ALLOC_MEM_FLAGS_USERPTR) {
>>>>                   ret = amdgpu_ttm_tt_get_userptr(&dumper_bo->tbo,
>>>> - &bo_priv->user_addr);
>>>> +                                &bo_priv->user_addr,
>>>> +                                &user_flags);
>>>>                   if (ret) {
>>>>                       pr_err("Failed to obtain user address for 
>>>> user- pointer bo\n");
>>>>                       goto exit;
>>>
>
