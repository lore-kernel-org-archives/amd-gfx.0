Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D738F606A32F
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 06:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1eck9Vk0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 751C810F60D;
	Tue,  8 Dec 2026 06:45:14 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012056.outbound.protection.outlook.com [40.107.209.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9080110F546
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 06:45:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VWVq/3owrO1L1KcnmIvuupTaLWlugtkD4+X+YnvgC2Nqx72LynKXfLv0BgZ7S5+IfHIAsEWO2ywb2sQr8W7UVyyHc3X/ozkNVmSqq/RfTR4mDIXdOo0gy4VLFuNpw4Ueb6Rr+s5fVVrMeGeWGYlDoRTCPUFwE0wruThZDLTeF5potao+PZwJ284PQpU0lUTsCdcP6nSXY5prowS5MMfwT2GN3SNRoSDQjf5mfN4RTRK+P1D81J7BEIGpZEipUdAD38vhWD8DpG9Nx+SUcBpB9BAJa6dfGaANrdnxSc+h2VebLivVxR9DCJw3gyy3KUYxjWHuxK+NffQsSsC5o8+V4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V99LbRZbGMqq9NyP759w1Mrb9S5KVuAHoOcejsZeV8k=;
 b=DfE4KDu4PW2xTOMgS32xnzU0OSKRcW3irYGkGLUU+KOLh+R03EZwkfsLdJIffP3lbbe7okxDLkvUypc4X2yS4Zmnjanh/9RshgP5B7GG21Ci8Ut7bIRN2EuIFMAr7NPQzYh2vP41GgCPY0BUlISHyil64TTkOhod5ZaaCByL2bn7g0/Sb29c7Dyzd0+VTdY0IeLgycOcEbTtVnK1BcPYu+gr2YtfjbZtheY/AbkAZpOc+aobfWEqtB98K9a9LuHzJw6IvzZ80UxzO4bBj7/08lWxBAMjxje8q2TLSvF3OlftN9UB9D5Fvs8JHCf/X5AivhXfus3b2YIaLoSdBcYBpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V99LbRZbGMqq9NyP759w1Mrb9S5KVuAHoOcejsZeV8k=;
 b=1eck9Vk0VXF0UlB1yiOsaP0vc/L4eEIpLJvfLxh49I+y9ivrSs8QuPcqFoC13/BRBwdSjcPWGvoPVANR//KyGoul3Gx5iW0dGfG5KxCBBIa7iXsBx1O/irM86J24XLKzjsb4Pyy4MBnto0sX527AISSHA2M5URsrwGJgYY9WhWo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by SJ2PR12MB8784.namprd12.prod.outlook.com (2603:10b6:a03:4d0::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:45:03 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Tue, 8 Dec 2026
 06:45:02 +0000
Message-ID: <99c648c7-045a-45de-920f-5eb3b049b5a8@amd.com>
Date: Tue, 8 Dec 2026 01:45:00 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: add in-place userptr write access upgrade
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Junhua Shen <Junhua.Shen@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Philip Yang <Philip.Yang@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Chris Freehill <Chris.Freehill@amd.com>, Kent Russell
 <Kent.Russell@amd.com>, Maneesh Gupta <Maneesh.Gupta@amd.com>,
 Denny Iriawan <Denny.Iriawan@amd.com>, David Yat Sin <David.YatSin@amd.com>,
 Huang Rui <ray.huang@amd.com>, Jenny Liu <Jenny-Jing.Liu@amd.com>,
 Zhu Lingshan <lingshan.zhu@amd.com>, Honglei Huang <honglei1.huang@amd.com>,
 Yiru Ma <yiru.ma@amd.com>
References: <20261201112332.44784-1-Junhua.Shen@amd.com>
 <98d1d9f9-7e34-4d53-b419-7ef534093d1c@amd.com>
 <6e6abe45-b6d6-4647-8de2-3401800c5f30@amd.com>
 <20261202095040.94859-1-Junhua.Shen@amd.com>
 <be2fc95a-b223-4a56-aa88-7ef41d11f2d0@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <be2fc95a-b223-4a56-aa88-7ef41d11f2d0@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0246.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10f::10) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|SJ2PR12MB8784:EE_
X-MS-Office365-Filtering-Correlation-Id: 37d05c1c-6c0a-4f5c-daec-08df54f6c8d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|5023799004|6133799003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|261009223327099003|261009223027099003|261009220027099003|261009221227099003|261009221727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: PJUGTBNAJwzx6RpwZPzo59OL40Arir5gJHNL6fe0QP271O9jdEjSSe68StBDPmQOk+nYvi/kOFq7l0n2sJvqt0PTPXxOqbWrFnZIugWKhML/RfEsfc6xXxHuM1po+1R6a7cWVOZEvpKtCDqlykaC6Jr5PFnrV/y2YCWohxoacHl5+fet/piJnwRKHFZaLUH+2VCf+RlwsKkDNAG//vwfuzTb2mEhPQYnxnFUOIKRysAYVIjt9U080Mi9FpqCt4fhrwnUBp6oMVLsGyX/Mnw3i3dkr6wz7oa+sjyQIQguuFbgcAhnQ9YkrkV+T8JbJL1EJmewBstcicEs97N+VmUkI9vtoUvhw0YTEQlBtrLfvKu79zkDySV6SSK5M5UFkBgHZTV7AfvwrsaLCpvIpyW7rEpXHTYnvoiOVU5pUcHTo2K5rGM+o5aY2aJv5MHUfg2g3esnvwrUauXPl0sQAjAKEybGkzd4kTl/FtlZ9R7kpJUCgiRkSi1HUmhGg16vjcRiioL2IzuN1lkPbXrCTnESOZDNSLOsuQPr1wfdwDAnaUbp9KMISbeOOKjhaxS64/J+8Ee6Sac8j8EZUYpkgmp4hJ4WybvGaulGjUfSGEHJl+wlP5mgYAq3DJgYci2gG6jh
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(5023799004)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(261009223327099003)(261009223027099003)(261009220027099003)(261009221227099003)(261009221727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?akIzdUw1N2N5YWF4ejFVUFVNbVJxSUppYTNnbnp4TkFGZ096eVJldTBlZTFG?=
 =?utf-8?B?VGhHUERudmlWWlpsd2QyWXBxMHJrdVRRKzVyRW92c2UyTXNxTWFIUjhlaFRu?=
 =?utf-8?B?RVU1a2lXME85b3R2R0FyWHMvbnVDbzNYdk1XbjdpZGVoaHlyTHV2VGtYVmlB?=
 =?utf-8?B?SzAyelUyeGpIcHN4aWJrTFVTTnZhNzBRbWdZb3l4a3JEUWhwaE1wSy95V25F?=
 =?utf-8?B?MUdTa2gyd2FkeEVSS0lybTB4a1dBZ2QrMlJxUStVbGRERnlKM2J1ZWo2VStB?=
 =?utf-8?B?QkNFcm1CQ1o0YnJLUk5lZ0ZVdDBRQVlyV0tocW1HbFJHMVg1bHhZUjF5K3ZO?=
 =?utf-8?B?OVBCL2ZWajlHSE1GdFEvZnJXQWg3djlhS1owU28wRURpTEJ5WEdaUmFYaWtx?=
 =?utf-8?B?dW5LejZpL3J1WmdSYjVUcEVNREVyUWNCVDdNMDlqMmhVZUJ2OFJib09OVzVD?=
 =?utf-8?B?cnhqQ3FPL1ViUE9JWm1MeHlGNXdaZjF4U2kzaFBXcXRBT0Vka2loOC80ZXBH?=
 =?utf-8?B?alh4MVlDcTQ3QzRIMmdGNmM5SFQzUHQ1QUJPSnJCamtWTDZnUTRvM09CR2s2?=
 =?utf-8?B?bDhuQU5XOUhBckNlMldOZS9LMlJrUEhhMnFKcnpJOFFUejRlQlI2dFhxNHFi?=
 =?utf-8?B?dzZ3TzlOZTYvZmoxckxjZFkrQmhnTnVaL3c4RmVnODhDbWN1RlRRL04rcTBT?=
 =?utf-8?B?dlNCMm1VeEdBaStvN0JxWUlLNjl1bU15bjN0OG1HaHBJQ0pNa2hSbmdFdFpL?=
 =?utf-8?B?RFJMYVRzMDdxNWxTVlg3dlpRbDJoZkxwUzRrOXV3K25lSHhYNEVvMmswZThM?=
 =?utf-8?B?YWY3SEV4Rk9OamJvbVpma0dIZm1HMUN5QjlQdUJ1RXUrV3Bqc001NS91RXpF?=
 =?utf-8?B?RHRGdVZuOFFXUm9xbEZRNnR4aGowTEYyOUd4R21MMTZGV1VOQjJaMmVrVGJi?=
 =?utf-8?B?MmRKdVo0aXAwTEJzZGF6cWF1Rk1lTzlpYy92UDhQSE5rbVdhWUpPSHorTDU5?=
 =?utf-8?B?Q0lGU2VoVEVwK2hXT2Z0NzN0RTZiTU9zNVIzQWI1UThNRmNiL2lsK3BIYnpx?=
 =?utf-8?B?K2l2SEIwcmNNVXA5TlAwS09KMU1YQ1VUU0Y1Uk5EeUxVRnpuNTI3T1E1aGMv?=
 =?utf-8?B?UzBQUnJBODlJZGxzbVFWVFI3clpLd0dCR0RnNWUwWUVIVSs4MnlZcXJ4aE0x?=
 =?utf-8?B?U0pvWEhlbENiNGxhNFBVc2JFTnJpWFhKU2p0NjYvRnJlSC9Bek83TjcranEr?=
 =?utf-8?B?c0VTRTArWldhcnYwWlRJM1NmeVZCRUVWWDF3VlRnbFBtdmhETTNiNWlIc3BP?=
 =?utf-8?B?c2dBcGJTSkZtbEdwa2NWbFppbHAvWHlvUEV3M0xBMFl1dlhMZjFSbGM2bmc1?=
 =?utf-8?B?MXRQYnpXQXBYMzQwZjNJMkYyRFl2bXFaeVVGbFN5UlkyK3BtMmNJM3JvS1Qv?=
 =?utf-8?B?TUNlUld0eE5kNXhUMEpiM1NJTVR0RSt3clVQeXdvamM5RTh0Wk9kbXY0MkxZ?=
 =?utf-8?B?V2UyalZpajFpWmU2TEZxenRhSnRTZ3NzNXZuN2NUL3FvUGxreTFjRHB0R1J6?=
 =?utf-8?B?M3pYYitxQStLdXZFOTBLRkhNTDIvSjJqd2VnMHFkQmd1NFA1L2lvdTFjWGtn?=
 =?utf-8?B?L21ZN0RFVjI1YThxYlFCMzBRUnlwYjlDVytXOE9XREo4K1R2TFBiM3dxeDJR?=
 =?utf-8?B?L1VsY2VkZVFZWmVyakd4a3JacERVSWJVTGFJV3F1OFdWaXVleDJESEZVMzRB?=
 =?utf-8?B?SkJHazBqOUtRTEsrbnJXSXYzK082Q1RvdHdlOWE1L2N6RXpEWjh3aVd0UVhQ?=
 =?utf-8?B?NXEzbkNPZVgzWXhFbHRPSDJmSGVyVTkzTFpkZitxdlBQWnBxVytEN2t2bkZi?=
 =?utf-8?B?VTRTZ29wRTBMcVRiL2NmQXViajVXL2lWS0pFdit6MHNVcXRaKzUyL042VTB5?=
 =?utf-8?B?RWxBREhuOGJZMU5LdGV5NkpveEZGUVhpN3ROMC96NytCVlVtZkFBTkVmOWg0?=
 =?utf-8?B?MVhaWStMTGx5Y3gxWkJBMnVDZUdqZ3d1RGl3ZFRHSmk0Tm5ZWDdXVld2dy9k?=
 =?utf-8?B?dkZHd2N4OHpYRTVPSC9kMFpnSjUxMHJUSXA2MmlWRHJPRWc2cVBBZ0pSNVdx?=
 =?utf-8?B?NldJWkF5S09YUTE4ZjhYUGpUMm9aY0dTR1o5Slh0V3pFRERQckhwUlppOEtQ?=
 =?utf-8?B?dXJNM0JYRTg0dEx2ajlsYkprckt1VXVRRk9qQ1hGci9xQTZSeFBJT0gzYlZu?=
 =?utf-8?B?anRyRTVxMU5DdXBsL0RWYTZnR1AvSFhubFM0bjdnNVRQNThseTJsMW05Sy9h?=
 =?utf-8?B?Mk9QUG1NcGhPWjRZclNKWm9lWURoN2dhbUp6VG43ZC9DZXZsTzRZUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37d05c1c-6c0a-4f5c-daec-08df54f6c8d4
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:45:02.2217 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nD48ANXvSzDtNlEOJDLp63rzj6OtAqznf067Oip5spT1QTQntfM0SrtPRlGz01a3bUNQyP3CfXpffqTXZxhM6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8784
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
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 07:22, Christian König wrote:
> On 12/2/26 10:50, Junhua Shen wrote:
>> On Tue, 01 Dec 2026 14:04:02 -0500, Felix Kuehling <felix.kuehling@amd.com> wrote:
>>> On 2026-12-01 09:16, Christian König wrote:
>>>> On 12/1/26 12:23, Junhua Shen wrote:
>>>>> Userptr BOs can be registered read-only so that pinning host memory for
>>>>> device access does not request write permission, which would, for
>>>>> example, break the copy-on-write sharing of a private file mapping.
>>>>> When the same host range later needs write access, the only option today
>>>>> is to unregister and re-register it, which recreates the BO and can move
>>>>> its GPU virtual address.
>>>>>
>>>>> Add AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE to upgrade an existing read-only
>>>>> userptr BO to read/write in place, without changing its VA or recreating
>>>>> the BO. On failure the BO keeps its original read-only state.
>>>> Yeah that is clearly not somethign we can do.
>>>>
>>>>> Signed-off-by: Junhua Shen <Junhua.Shen@amd.com>
>>>>> ---
>>>>> Background:
>>>>> In ROCm rocm-systems PR #15545 [1], the runtime changes host-to-device
>>>>> source pins from writable to read-only. Previously, those writable pins
>>>>> requested write permission even though the device only reads the buffer.
>>>>> On a MAP_PRIVATE file mapping, e.g. mmapped model weights, this breaks
>>>>> copy-on-write: every page is copied into anonymous memory, and for
>>>>> userptr the resulting MMU notifier evicts the process queues, repeatedly
>>>>> during a single model load.
>>>>>
>>>>> These read-only pins will be made internally by the runtime and avoid
>>>>> the COW copies, their memory overhead and the resulting queue evictions.
>>>>> However, the same host range can concurrently be registered writable by
>>>>> another user, such as hipHostRegister() or a device-to-host staging pin.
>>>> That is an illegal operation and needs to be rejected somehow.
>>>>
>>>>> User space shares one BO per range and reference-counts it. With SVM, a
>>>>> writable request just clears GPU_RO on the existing range. With
>>>>> userptr, the read-only BO can only be freed and re-allocated, which
>>>>> recreates the BO and can move its GPU VA while other registrants still
>>>>> use it, so user space has to fail the writable request. This ioctl lets
>>>>> userptr behave like SVM.
>>>> That this doesn't work is perfectly intentional behavior, mappings must be made either readonly or read/write but not mixed by the application.
>>>>
>>>> I think we rather need to fix the SVM side to return an error when a read-only range is made read-write without unmapping it in between.
>>> AFAICT this has nothing to do with SVM. This is about the legacy userptr
>>> API. ROCr shouldn't even use this on GPU+kernel combinations that
>>> support SVM. Therefore I strongly suspect that this kind of hack isn't
>>> needed in the upstream driver in the first place.
>>>
>>>
>>>> So clear NAK from my side to this approach here.
>>> I agree.
>>>
>> Thanks Christian and Felix.
>>
>> Understood, I will focus on SVM path instead.
> Well what I wanted to point out is that the SVM path is most likely incorrect as well.
>
> When the application says something should be accessed only read-only and then later says that the same VA region should be accessed read/write without unmapping it in between then that is an application bug.

I'm not so sure about that. At last with XNACK off, the SVM attribute 
API replaces a GPU page fault by mapping the memory for GPU access. If 
the read-only attribute is specified, that's like a read-fault from the 
GPU. If later the application changes its mind, that's like the GPU 
causing a write fault on a later access. It doesn't change the VMA. I 
don't see why that's a bug.

The driver together with hmm_range_fault just has to make sure that COW 
is triggered at this point and the read-only PTEs gets upgraded to 
writable with the new addresses.

I'm also rethinking my objection to finding a solution for the userptr 
API. With some virtualization and gVisor use cases, SVM doesn't work, 
but userptr does. We'll probably want a solution for these cases at some 
point. The same memory could be mapped multiple times at different GPU 
virtual addresses, so we never need to change the properties of an 
existing mapping. This is already possible when an application creates 
multiple overlapping userptr mappings. This should be doable purely with 
user mode changes.

Regards,
   Felix


>
> Regards,
> Christian.
>
>> Regards,
>> Junhua
>>
>>> Regards,
>>>     Felix
>>>
>>>
>>>> Regards,
>>>> Christian.
>>>>
>>>>> This builds on the read-only userptr registration series:
>>>>> https://lore.kernel.org/all/20261117042051.768201-1-Junhua.Shen@amd.com/
>>>>> Without it no KFD userptr is registered read-only and this ioctl is a no-op.
>>>>>
>>>>> Upgrade flow:
>>>>> - Reject non-writable or unmapped VMAs up front, before touching queues.
>>>>> - Evict the process queues, unmap the BO on every GPU where it is mapped,
>>>>>     sync, flush TLBs and drop peer DMA mappings (still DMA_TO_DEVICE).
>>>>> - Re-fault the pages for write, unbind the old read-only GTT binding and
>>>>>     rebind with DMA_BIDIRECTIONAL, then publish WRITABLE and refresh the
>>>>>     cached attachment PTE flags.
>>>>> - Remap on the same GPUs, sync, flush TLBs and restore the queues.
>>>>> On any failure the BO keeps its read-only state and its original mappings
>>>>> are restored. -EAGAIN is propagated and retried by libhsakmt.
>>>>>
>>>>> User space and tests (ROCm rocm-systems [1]):
>>>>> - libhsakmt: use the ioctl when a read-only registered range is
>>>>>     re-registered writable (fmm.c).
>>>>> - kfdtest: KFDMemoryTest.MemoryRegisterReadOnly and
>>>>>     MemoryRegisterUserPtrUpgrade{,Unmapped,ProtReadFail,CowZeroPage,
>>>>>     RemapAfterUnmap,ActiveQueue,MultiGPU}.
>>>>>
>>>>> [1] https://github.com/ROCm/rocm-systems/pull/15545
>>>>>
>>>>> Tested on gfx1151 (single GPU): all of the above pass with HSA_USE_SVM=0;
>>>>> MultiGPU is skipped on single-GPU systems, so the multi-GPU path has not
>>>>> been exercised on hardware.
>>>>>
>>>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   3 +
>>>>>    .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 200 ++++++++++++++++++
>>>>>    drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      | 130 ++++++++++++
>>>>>    include/uapi/linux/kfd_ioctl.h                |  17 +-
>>>>>    4 files changed, 348 insertions(+), 2 deletions(-)
>>>>>
>>>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
>>>>> index 74dc307e5140..f1b899c18505 100644
>>>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
>>>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
>>>>> @@ -337,6 +337,9 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(struct amdgpu_device *adev,
>>>>>    					  struct kgd_mem *mem, void *drm_priv);
>>>>>    int amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(
>>>>>    		struct amdgpu_device *adev, struct kgd_mem *mem, void *drm_priv);
>>>>> +int amdgpu_amdkfd_gpuvm_check_userptr_writable(struct kgd_mem *mem);
>>>>> +int amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(struct amdgpu_device *adev,
>>>>> +						 struct kgd_mem *mem);
>>>>>    int amdgpu_amdkfd_gpuvm_dmaunmap_mem(struct kgd_mem *mem, void *drm_priv);
>>>>>    int amdgpu_amdkfd_gpuvm_sync_memory(
>>>>>    		struct amdgpu_device *adev, struct kgd_mem *mem, bool intr);
>>>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>>>>> index 342a7cefaacd..51de1ba19d60 100644
>>>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>>>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>>>>> @@ -1937,6 +1937,206 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
>>>>>    	return ret;
>>>>>    }
>>>>>    
>>>>> +/**
>>>>> + * amdgpu_amdkfd_gpuvm_check_userptr_writable - Fast pre-check that all VMAs
>>>>> + * backing a userptr BO are currently mapped and writable.
>>>>> + * @mem: KFD userptr BO to check
>>>>> + *
>>>>> + * Allows callers to reject non-writable (e.g. PROT_READ) or unmapped ranges
>>>>> + * before evicting user queues and tearing down GPU mappings.
>>>>> + *
>>>>> + * Return: 0 if the whole range is writable, -EPERM if a VMA is not writable,
>>>>> + * -EFAULT if part of the range is unmapped, or another negative error code.
>>>>> + */
>>>>> +int amdgpu_amdkfd_gpuvm_check_userptr_writable(struct kgd_mem *mem)
>>>>> +{
>>>>> +	struct amdgpu_bo *bo = mem->bo;
>>>>> +	struct vm_area_struct *vma;
>>>>> +	struct mm_struct *mm;
>>>>> +	unsigned long start, end, addr;
>>>>> +	u64 user_addr = 0;
>>>>> +	int ret;
>>>>> +
>>>>> +	if (!bo || !amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>>>>> +		return -EINVAL;
>>>>> +
>>>>> +	ret = amdgpu_ttm_tt_get_userptr(&bo->tbo, &user_addr);
>>>>> +	if (ret)
>>>>> +		return ret;
>>>>> +
>>>>> +	mm = bo->notifier.mm;
>>>>> +	if (unlikely(!mm))
>>>>> +		return -EFAULT;
>>>>> +
>>>>> +	if (!mmget_not_zero(mm))
>>>>> +		return -ESRCH;
>>>>> +
>>>>> +	start = user_addr;
>>>>> +	if (check_add_overflow(start,
>>>>> +			       (unsigned long)bo->tbo.ttm->num_pages << PAGE_SHIFT,
>>>>> +			       &end)) {
>>>>> +		mmput(mm);
>>>>> +		return -EFAULT;
>>>>> +	}
>>>>> +
>>>>> +	mmap_read_lock(mm);
>>>>> +	addr = start;
>>>>> +	do {
>>>>> +		vma = vma_lookup(mm, addr);
>>>>> +		if (!vma) {
>>>>> +			ret = -EFAULT;
>>>>> +			break;
>>>>> +		}
>>>>> +		if (!(vma->vm_flags & VM_WRITE)) {
>>>>> +			ret = -EPERM;
>>>>> +			break;
>>>>> +		}
>>>>> +		addr = min(end, vma->vm_end);
>>>>> +	} while (addr < end);
>>>>> +	mmap_read_unlock(mm);
>>>>> +	mmput(mm);
>>>>> +
>>>>> +	return ret;
>>>>> +}
>>>>> +
>>>>> +/**
>>>>> + * amdgpu_amdkfd_gpuvm_upgrade_userptr_writable - In-place read-only -> read/write
>>>>> + * upgrade of a userptr BO.
>>>>> + * @adev: amdgpu device
>>>>> + * @mem: KFD BO to upgrade (must be an unmapped userptr BO)
>>>>> + *
>>>>> + * Caller must have quiesced user queues, unmapped and DMA-unmapped all GPU
>>>>> + * mappings of @mem, and will remap them after this returns. On failure, the
>>>>> + * BO's read-only state is preserved so the caller can restore the original
>>>>> + * read-only mappings.
>>>>> + *
>>>>> + * Return: 0 on success or if the BO is already writable, negative error code
>>>>> + * on failure.
>>>>> + */
>>>>> +int amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(struct amdgpu_device *adev,
>>>>> +						 struct kgd_mem *mem)
>>>>> +{
>>>>> +	struct amdkfd_process_info *process_info = mem->process_info;
>>>>> +	struct amdgpu_bo *bo = mem->bo;
>>>>> +	struct ttm_operation_ctx ctx = {
>>>>> +		.interruptible = false,
>>>>> +		.no_wait_gpu = false,
>>>>> +	};
>>>>> +	struct kfd_mem_attachment *entry;
>>>>> +	struct amdgpu_hmm_range *range;
>>>>> +	u64 user_addr = 0;
>>>>> +	bool unbound = false;
>>>>> +	int ret = 0;
>>>>> +
>>>>> +	if (!bo || !amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>>>>> +		return -EINVAL;
>>>>> +
>>>>> +	/* Already writable: nothing to do. */
>>>>> +	if (!amdgpu_ttm_tt_is_readonly(bo->tbo.ttm))
>>>>> +		return 0;
>>>>> +
>>>>> +	ret = amdgpu_ttm_tt_get_userptr(&bo->tbo, &user_addr);
>>>>> +	if (ret)
>>>>> +		return ret;
>>>>> +
>>>>> +	mutex_lock(&process_info->lock);
>>>>> +
>>>>> +	/* Clear the read-only flag and re-fault the user pages for write
>>>>> +	 * before touching the BO's placement, so a failure (e.g. -EPERM on a
>>>>> +	 * PROT_READ VMA or -EFAULT) leaves the existing read-only BO intact.
>>>>> +	 */
>>>>> +	ret = amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr, 0);
>>>>> +	if (ret)
>>>>> +		goto out_unlock;
>>>>> +
>>>>> +	range = amdgpu_hmm_range_alloc(NULL);
>>>>> +	if (unlikely(!range)) {
>>>>> +		ret = -ENOMEM;
>>>>> +		goto out_restore_ro;
>>>>> +	}
>>>>> +
>>>>> +	ret = amdgpu_ttm_tt_get_user_pages(bo, range);
>>>>> +	if (ret) {
>>>>> +		if (ret == -EAGAIN || ret == -EPERM || ret == -EFAULT)
>>>>> +			pr_debug("%s: Failed to get user pages: %d\n",
>>>>> +				 __func__, ret);
>>>>> +		else
>>>>> +			pr_err("%s: Failed to get user pages: %d\n",
>>>>> +			       __func__, ret);
>>>>> +		goto out_free_range;
>>>>> +	}
>>>>> +
>>>>> +	ret = amdgpu_bo_reserve(bo, true);
>>>>> +	if (ret) {
>>>>> +		pr_err("%s: Failed to reserve BO\n", __func__);
>>>>> +		goto out_free_range;
>>>>> +	}
>>>>> +
>>>>> +	/* Unbind the old GTT mapping with READONLY still set so TTM unmaps
>>>>> +	 * the SG table with its original DMA_TO_DEVICE direction, then rebind
>>>>> +	 * the writable pages with DMA_BIDIRECTIONAL.
>>>>> +	 */
>>>>> +	if (bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
>>>>> +		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
>>>>> +					  AMDGPU_GEM_USERPTR_READONLY);
>>>>> +		amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
>>>>> +		ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
>>>>> +		if (ret) {
>>>>> +			pr_err("%s: failed to unbind RO userptr BO\n", __func__);
>>>>> +			amdgpu_bo_unreserve(bo);
>>>>> +			amdgpu_hmm_range_free(range);
>>>>> +			goto out_unlock;
>>>>> +		}
>>>>> +		unbound = true;
>>>>> +		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr, 0);
>>>>> +	}
>>>>> +
>>>>> +	amdgpu_ttm_tt_set_user_pages(bo->tbo.ttm, range);
>>>>> +	amdgpu_bo_placement_from_domain(bo, mem->domain);
>>>>> +	ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
>>>>> +	if (ret) {
>>>>> +		pr_err("%s: failed to validate BO: %d\n", __func__, ret);
>>>>> +		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
>>>>> +					  AMDGPU_GEM_USERPTR_READONLY);
>>>>> +		if (unbound) {
>>>>> +			/* Re-bind read-only so the BO is not stranded in
>>>>> +			 * TTM_PL_SYSTEM when the caller remaps it.
>>>>> +			 */
>>>>> +			amdgpu_bo_placement_from_domain(bo, mem->domain);
>>>>> +			if (ttm_bo_validate(&bo->tbo, &bo->placement, &ctx))
>>>>> +				pr_err("%s: failed to restore RO userptr BO\n",
>>>>> +				       __func__);
>>>>> +		}
>>>>> +		amdgpu_bo_unreserve(bo);
>>>>> +		amdgpu_hmm_range_free(range);
>>>>> +		goto out_unlock;
>>>>> +	}
>>>>> +	amdgpu_bo_unreserve(bo);
>>>>> +	amdgpu_hmm_range_free(range);
>>>>> +
>>>>> +	/* Publish the writable state and refresh cached attachment PTE flags
>>>>> +	 * so the caller's remap installs writable PTEs.
>>>>> +	 */
>>>>> +	mutex_lock(&mem->lock);
>>>>> +	mem->alloc_flags |= KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE;
>>>>> +	list_for_each_entry(entry, &mem->attachments, list)
>>>>> +		entry->pte_flags = get_pte_flags(entry->adev,
>>>>> +						 entry->bo_va->base.vm, mem);
>>>>> +	mutex_unlock(&mem->lock);
>>>>> +
>>>>> +	mutex_unlock(&process_info->lock);
>>>>> +	return 0;
>>>>> +
>>>>> +out_free_range:
>>>>> +	amdgpu_hmm_range_free(range);
>>>>> +out_restore_ro:
>>>>> +	amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
>>>>> +				  AMDGPU_GEM_USERPTR_READONLY);
>>>>> +out_unlock:
>>>>> +	mutex_unlock(&process_info->lock);
>>>>> +	return ret;
>>>>> +}
>>>>> +
>>>>>    int amdgpu_amdkfd_gpuvm_free_memory_of_gpu(
>>>>>    		struct amdgpu_device *adev, struct kgd_mem *mem, void *drm_priv,
>>>>>    		uint64_t *size)
>>>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>>>> index 3d2136adb62b..05898e8b5064 100644
>>>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>>>> @@ -1277,6 +1277,133 @@ static int kfd_ioctl_alloc_memory_of_gpu(struct file *filep,
>>>>>    	return err;
>>>>>    }
>>>>>    
>>>>> +/* Upgrade an already registered userptr BO from read-only to read/write in
>>>>> + * place.
>>>>> + */
>>>>> +static int kfd_ioctl_upgrade_userptr_writable(struct file *filep,
>>>>> +		struct kfd_process *p, void *data)
>>>>> +{
>>>>> +	struct kfd_ioctl_upgrade_userptr_writable_args *args = data;
>>>>> +	struct kfd_process_device *pdd, *peer_pdd;
>>>>> +	DECLARE_BITMAP(bitmap_mapped, MAX_GPU_INSTANCE);
>>>>> +	DECLARE_BITMAP(bitmap_unmapped, MAX_GPU_INSTANCE);
>>>>> +	bool has_mapped = false;
>>>>> +	struct kgd_mem *mem;
>>>>> +	long err = 0;
>>>>> +	int i;
>>>>> +
>>>>> +	mutex_lock(&p->mutex);
>>>>> +
>>>>> +	pdd = kfd_process_device_data_by_id(p, GET_GPU_ID(args->handle));
>>>>> +	if (!pdd) {
>>>>> +		err = -EINVAL;
>>>>> +		goto err_unlock;
>>>>> +	}
>>>>> +
>>>>> +	mem = kfd_process_device_translate_handle(pdd, GET_IDR_HANDLE(args->handle));
>>>>> +	if (!mem) {
>>>>> +		err = -EINVAL;
>>>>> +		goto err_unlock;
>>>>> +	}
>>>>> +
>>>>> +	if (!(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_USERPTR)) {
>>>>> +		err = -EINVAL;
>>>>> +		goto err_unlock;
>>>>> +	}
>>>>> +
>>>>> +	if (mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE)
>>>>> +		goto err_unlock;
>>>>> +
>>>>> +	/* Fast pre-check: reject non-writable or unmapped VMAs before
>>>>> +	 * evicting user queues and tearing down GPU mappings.
>>>>> +	 */
>>>>> +	err = amdgpu_amdkfd_gpuvm_check_userptr_writable(mem);
>>>>> +	if (err)
>>>>> +		goto err_unlock;
>>>>> +
>>>>> +	bitmap_zero(bitmap_mapped, MAX_GPU_INSTANCE);
>>>>> +	bitmap_zero(bitmap_unmapped, MAX_GPU_INSTANCE);
>>>>> +	if (mem->mapped_to_gpu_memory) {
>>>>> +		for (i = 0; i < p->n_pdds; i++) {
>>>>> +			if (p->pdds[i]->drm_priv &&
>>>>> +			    amdgpu_amdkfd_bo_mapped_to_dev(p->pdds[i]->drm_priv,
>>>>> +							   mem))
>>>>> +				set_bit(i, bitmap_mapped);
>>>>> +		}
>>>>> +		has_mapped = !bitmap_empty(bitmap_mapped, p->n_pdds);
>>>>> +	}
>>>>> +
>>>>> +	if (has_mapped) {
>>>>> +		/* Stop all user queues before tearing down the read-only
>>>>> +		 * mappings so no in-flight GPU access faults on unmapped PTEs.
>>>>> +		 */
>>>>> +		err = kfd_process_evict_queues(p, KFD_QUEUE_EVICTION_TRIGGER_USERPTR);
>>>>> +		if (err)
>>>>> +			goto err_unlock;
>>>>> +
>>>>> +		for_each_set_bit(i, bitmap_mapped, p->n_pdds) {
>>>>> +			peer_pdd = p->pdds[i];
>>>>> +			err = amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(peer_pdd->dev->adev,
>>>>> +									mem, peer_pdd->drm_priv);
>>>>> +			if (err)
>>>>> +				break;
>>>>> +			set_bit(i, bitmap_unmapped);
>>>>> +		}
>>>>> +
>>>>> +		/* Sync, flush TLBs, and drop peer DMA mappings for every GPU
>>>>> +		 * actually unmapped above before either upgrading or remapping,
>>>>> +		 * so dmaunmap uses the original DMA_TO_DEVICE direction and
>>>>> +		 * remap will not leak an existing peer SG table.
>>>>> +		 */
>>>>> +		if (!bitmap_empty(bitmap_unmapped, p->n_pdds)) {
>>>>> +			long sync_err;
>>>>> +
>>>>> +			sync_err = amdgpu_amdkfd_gpuvm_sync_memory(pdd->dev->adev, mem, false);
>>>>> +			if (sync_err && !err)
>>>>> +				err = sync_err;
>>>>> +
>>>>> +			for_each_set_bit(i, bitmap_unmapped, p->n_pdds) {
>>>>> +				peer_pdd = p->pdds[i];
>>>>> +				kfd_flush_tlb(peer_pdd);
>>>>> +				amdgpu_amdkfd_gpuvm_dmaunmap_mem(mem, peer_pdd->drm_priv);
>>>>> +			}
>>>>> +		}
>>>>> +	}
>>>>> +
>>>>> +	if (!err)
>>>>> +		err = amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(pdd->dev->adev, mem);
>>>>> +
>>>>> +	if (has_mapped) {
>>>>> +		long map_err;
>>>>> +
>>>>> +		/* Restore mappings on every GPU that was unmapped: writable
>>>>> +		 * PTEs on success, or the original read-only PTEs on rollback.
>>>>> +		 */
>>>>> +		for_each_set_bit(i, bitmap_unmapped, p->n_pdds) {
>>>>> +			peer_pdd = p->pdds[i];
>>>>> +			map_err = amdgpu_amdkfd_gpuvm_map_memory_to_gpu(peer_pdd->dev->adev,
>>>>> +									mem, peer_pdd->drm_priv);
>>>>> +			if (map_err && !err)
>>>>> +				err = map_err;
>>>>> +		}
>>>>> +
>>>>> +		if (!bitmap_empty(bitmap_unmapped, p->n_pdds)) {
>>>>> +			map_err = amdgpu_amdkfd_gpuvm_sync_memory(pdd->dev->adev, mem, false);
>>>>> +			if (map_err && !err)
>>>>> +				err = map_err;
>>>>> +
>>>>> +			for_each_set_bit(i, bitmap_unmapped, p->n_pdds)
>>>>> +				kfd_flush_tlb(p->pdds[i]);
>>>>> +		}
>>>>> +
>>>>> +		kfd_process_restore_queues(p);
>>>>> +	}
>>>>> +
>>>>> +err_unlock:
>>>>> +	mutex_unlock(&p->mutex);
>>>>> +	return err;
>>>>> +}
>>>>> +
>>>>>    static int kfd_ioctl_free_memory_of_gpu(struct file *filep,
>>>>>    					struct kfd_process *p, void *data)
>>>>>    {
>>>>> @@ -3682,6 +3809,9 @@ static const struct amdkfd_ioctl_desc amdkfd_ioctls[] = {
>>>>>    
>>>>>    	AMDKFD_IOCTL_DEF(AMDKFD_IOC_PROFILER,
>>>>>    			kfd_ioctl_profiler, 0),
>>>>> +
>>>>> +	AMDKFD_IOCTL_DEF(AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE,
>>>>> +			kfd_ioctl_upgrade_userptr_writable, 0),
>>>>>    };
>>>>>    
>>>>>    #define AMDKFD_CORE_IOCTL_COUNT	ARRAY_SIZE(amdkfd_ioctls)
>>>>> diff --git a/include/uapi/linux/kfd_ioctl.h b/include/uapi/linux/kfd_ioctl.h
>>>>> index 3d608d6b0ab8..d08166fe98fd 100644
>>>>> --- a/include/uapi/linux/kfd_ioctl.h
>>>>> +++ b/include/uapi/linux/kfd_ioctl.h
>>>>> @@ -50,9 +50,10 @@
>>>>>     * - 1.22 - Add queue creation with metadata ring base address
>>>>>     * - 1.23 - Add profiler control ioctl to enable/disable profiler on a process
>>>>>     * - 1.24 - Enable SVM no-access attributes
>>>>> + * - 1.25 - Add userptr read-only -> read/write upgrade ioctl
>>>>>     */
>>>>>    #define KFD_IOCTL_MAJOR_VERSION 1
>>>>> -#define KFD_IOCTL_MINOR_VERSION 24
>>>>> +#define KFD_IOCTL_MINOR_VERSION 25
>>>>>    
>>>>>    struct kfd_ioctl_get_version_args {
>>>>>    	__u32 major_version;	/* from KFD */
>>>>> @@ -449,6 +450,15 @@ struct kfd_ioctl_alloc_memory_of_gpu_args {
>>>>>    	__u32 flags;
>>>>>    };
>>>>>    
>>>>> +/* Upgrade an already registered userptr BO from read-only to read/write in place
>>>>> + *
>>>>> + * Rebuilds the GPU mapping with write permission without a free/re-alloc; user
>>>>> + * space does not unmap. Only the read-only -> read/write direction is supported.
>>>>> + */
>>>>> +struct kfd_ioctl_upgrade_userptr_writable_args {
>>>>> +	__u64 handle;			/* to KFD */
>>>>> +};
>>>>> +
>>>>>    /* Free memory allocated with kfd_ioctl_alloc_memory_of_gpu
>>>>>     *
>>>>>     * @handle: memory handle returned by alloc
>>>>> @@ -1723,7 +1733,10 @@ struct kfd_ioctl_profiler_args {
>>>>>    #define AMDKFD_IOC_PROFILER			\
>>>>>    		AMDKFD_IOWR(0x28, struct kfd_ioctl_profiler_args)
>>>>>    
>>>>> +#define AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE	\
>>>>> +		AMDKFD_IOW(0x29, struct kfd_ioctl_upgrade_userptr_writable_args)
>>>>> +
>>>>>    #define AMDKFD_COMMAND_START		0x01
>>>>> -#define AMDKFD_COMMAND_END		0x29
>>>>> +#define AMDKFD_COMMAND_END		0x2A
>>>>>    
>>>>>    #endif
