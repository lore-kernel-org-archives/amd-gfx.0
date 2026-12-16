Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D3E606A68B
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ufYDZuGR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0012B10E031;
	Wed, 16 Dec 2026 12:07:46 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012034.outbound.protection.outlook.com
 [40.93.195.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C632710E031;
 Wed, 16 Dec 2026 12:07:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o/ZWjZumDsTgfQVTMP7h83dU52KUWP3FlqS6hHonKzSQj7HUwnHc277AN0XicuXbH6Oha54km1bJbL8GhUA2hJ0qe2BBD/yQNaS8jw7DBih2s4AJu1mV6h3jEgf3ogvEahtXFM1CCRZs49cgQCV5iT3X6iWLpp0MWmijLWgzJPsXDh3L0MQzA0evsxmsG6SuuzoRS8fehbfy0z+2oV1a/s16gPPcKpCSf5XfonY2kjrtZI9ObJ/kOuhQbbcaKwKYRQaRq1wkgmMnPX1aPIaMTGKK7iWQgoiPO4yz0d4DnoQ2lycK1fpNaRd+LsmYOqU0UAYPobtzZzzqPWZ/i06R0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Iuggl0rmmNNj9MhS40Hy3ujKUhuwQ8/Y+zm1673Pww=;
 b=W/yIzJMMQppDFNyjXnClerFI5JzLGzmI78P8awFEAuKQnSCj98lsX+mto6h+2yfD0cpRnfmNh5jqXOJ/LyfAMER29S8HkAgNBY2EC2toT5A7qnUcyPWsGEnPZfPOGnZOwhAgw/BvI69tjzZrPjSOYKFwZpzgByRMPcUN1jYH2H+rFd8z/89rBVLH3TF75W0SmVNTFQzorT7o6pVATKO2J0Y5IRX3uyoKVz8/ZmzTXo9Yed0wqK9+FtooT0LJyFMzwq+9TUXUq0kB5Uuem/IAqQJIJtkB/p8wD7lUf3GiVXYSTTvkgn5sh2TJoV8gR1Jx/dIgk9HPbCGd0lMyiGMfIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Iuggl0rmmNNj9MhS40Hy3ujKUhuwQ8/Y+zm1673Pww=;
 b=ufYDZuGRsKKt97FJ5ytfo1+LcmbM4pqZDj21dJNvZEd3r+WqIxcS/BKcZoKAY88FHtmC0DisCFPf+cvP8VYQ4szW5iNwlhzaZQ6Mbe0t2ax5woe5qUmDAUAItSUdJh3LoK6GN8WJylSzR1VgMIzcTTW82znc5ohFlae471bqe4Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by MW3PR12MB4473.namprd12.prod.outlook.com (2603:10b6:303:56::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:07:35 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 12:07:35 +0000
Message-ID: <3067972a-2bfb-4732-ab26-f9e112fe2195@amd.com>
Date: Wed, 16 Dec 2026 13:07:31 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on
 soft recovery
To: Craig Andrews <candrews@integralblue.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 ZhenGuo Yin <zhenguo.yin@amd.com>
References: <bc507ca7-c9ac-437e-a568-ae9ca7215026@amd.com>
 <20261216022244.1472243-1-candrews@integralblue.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216022244.1472243-1-candrews@integralblue.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MN2PR01CA0044.prod.exchangelabs.com (2603:10b6:208:23f::13)
 To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|MW3PR12MB4473:EE_
X-MS-Office365-Filtering-Correlation-Id: d511da62-0dae-481b-c055-08df5b6d2b85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|261022105027099003|10067099003|261102130727099003|261102123227099003|261026140227099003|261026121527099003|261021135927099003|261022075727099003|261028144727099003|261021121427099003|5023799004|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: PH4WEcRj21voqpvuYU2oH3v4/B4bfdpDbChXYjhpslr/0Nk6sykQBjbBWEPQmAeIHGIb5ql0R+lH8pNu+WA3v9XQVpINigQSAEWv9LDxK6L3kITyg7wplceY/TS86z8rSbOmgZwc/4umwdww7JGpYCoRG2nh8u8bMm4Eh2sqeQkU6HkXgrLP5IttmNfGKQvvbkiDLXvl9UPqdsGcpJWvzggyyLAYiluPvHlRKgkZwemM6xWHPztY+0eEqj/7Xzaql6UaTC/ZCOx4NmwZEQU83/APQPG/VuX4bKPyt29R2ligI2QuusBzswzXKnTedtNw8LXiJy5ceaUMe4bREEZhswi21hFyoPrHNnEVdHwkVu/WOegLeoRLpl1zNuJ6Y5KKLQarFKdLIXANeEJDXWqUukGOiezdZrsyf/Dq8Moyt89KTw5yr+yijwyX6XbY0YO//qPNMZ3arvBsp205lG0DKpjyBMKVi8X32ecIVRd62yIlRKCuX4OusgktbMusEDqVb9dVCn+W/yhOHOCiRNBwzqIAyGgtaN++yX3skSB95qeQ9uV0K63SHR1n8o8XPzk7JZMR3r4rgcg1kMsNzHWcK+ggmG9AI/f/V6xwMtYZettA+hhPcnVz+hVAZJ0uhRAUdLCWGoMK53y6wPvaKyin+fgIAU8X9pxPy9H+ifke9+A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(261022105027099003)(10067099003)(261102130727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021135927099003)(261022075727099003)(261028144727099003)(261021121427099003)(5023799004)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WTJWcERCQnpxelBybkVCNXIzVmhnb3JsN1RNTnBIWVVTdUI3MFlWOXBWL3BO?=
 =?utf-8?B?TURRd2xyLzZqWWF4ejQrblYrcThZbGdPMUxnWDBxMmxZVHdnNnlVQnV5ekp3?=
 =?utf-8?B?T0NodXlwdEVwVmF4U2syRTFFMTBrWFVrM1lSVzdrOEhwYitYS1N0NEpLem1T?=
 =?utf-8?B?Vk85VU5zSy9wZ0V1YWZreEF5LzFKWitkMzVRNmtkbmNlL09VMzFJSCtXd3g4?=
 =?utf-8?B?bVVGMVljemJjM3g5MGVpZnczSWV0TitJbmxBVVlLejhHZ29HbUkxT2dKbGJh?=
 =?utf-8?B?WXVRK1F3QkdsaDgvRm1lMjc1N3o0cE0wTDRKOTE0TTRiNHJEUkp6Tmh0YStL?=
 =?utf-8?B?SmhZd0l1WmlRdzBKUEFzSThvdnJOTnJtMm50TDNxb2MyZlZuTDNZb0p0L1gw?=
 =?utf-8?B?WEVpTFVNVVlpd3M0NXQ1Slp3cDBYbHd0V3ZlZTdPdE1lMXBUdDJ4TEtabVdC?=
 =?utf-8?B?SjRBQ3pqWm4zT1IyMXlqdE04bitRejZ6dEZrVkVNcG55QXpMQklpVGo5RVo3?=
 =?utf-8?B?NjNpQ1I4bXpidC9BcldmUDVFNVhVclVRdnJqTmZwUE9Na3lEbkhVYks4cWVJ?=
 =?utf-8?B?eFpOKzZXYWNQTWxLOWlxWjJEZ0NYeUFYeDZ6OTVsWVJ5UXYrYUwrT1poT3Mz?=
 =?utf-8?B?bW83RndjYnM1OUhlcTFxcitpNTgzd3c2Q0xMY1JmcHJROFZCaUNKNlRRS1Rq?=
 =?utf-8?B?YUZOcUVsbzJFa0F3My9KZVExUmdNN3dzZkQ2dE9YeUhaYXpnS0NTbkpHdCtF?=
 =?utf-8?B?OEhFV1pjVlB5a1dTdFVnQzcwQ1NBSEpSMUlUNDFyMEVaRnhnM3ZsZHdudERU?=
 =?utf-8?B?dlFlYkd4U3Y2RXhCY3JSSlZqdmY1NUdWTDJvN3NoS2lsQ3R6TW9ucVpFamZW?=
 =?utf-8?B?azhaeHpiZElWMGVIeEdIYlRmaWJDdFJoYVdCbGo1VlpQN3ZhU1NCVVVWMmp5?=
 =?utf-8?B?QkgycHBiYWp4SG15Yjc0dER5VVBJSmNxWTQyWlNGaUd3Yk84bnBpeURSTDJU?=
 =?utf-8?B?K0NaMFh4em9LMzFhQW1wUUpTbkU3c0tpSERDdkxrNk1UQ04zNnlrNzA0TWhw?=
 =?utf-8?B?cWdUNTdGQlhUbnhtZGxJalFiK0o5MWlxVSt4cUVWalFvZjUyRnpJejBCVDNF?=
 =?utf-8?B?L1lacTMxZVZERGxGRENqMWE1YWhhV0NMNFk4MnorcndSWTVocG9nZEVld1R1?=
 =?utf-8?B?R3BUMzZsSkZnODBreFYrYnI3dHB3NGdYa0FzVVJDSTF2bnVTRHlSZmZISVdZ?=
 =?utf-8?B?ZENNcmZwWmtHRlpXeUFWeEJmc2VPcUZPMDFSZUQ5UkFkeXRYeXJMbWtLZzNt?=
 =?utf-8?B?VDNrQ1BxcFB0aWJ2SmhtK2RFeE1Qc2RvYzd3N096Y2pRaDNrQWlXYXI1cDVk?=
 =?utf-8?B?ai9JS2d1cUJyUkFCcUJnT09pQnZaYjhldmJ5bjlack9vd0ZBWjNNNGNlK3p3?=
 =?utf-8?B?akFHbXNHUThmS1VuQUFCNXJGc3B1T1loblRLK1BtRk8vdEtPUkVlZkNGaXZa?=
 =?utf-8?B?T3JBbXBRMmcxd1hVaUp2VjRMS3ZHNXVXaTU4SFFZVHhHNG4vMi9sUVducjFZ?=
 =?utf-8?B?S3MwV0x0YWE4ZEw0VG5xTUtxeVQyT1VLenF2ay95dWNuMmpsYTlPdU9NeU81?=
 =?utf-8?B?MzhLSXJhdUpMK2llSnpqWnBYQmVXTG5ORG9VNGE2aHBHK0pRMEFmYmZ0bmhv?=
 =?utf-8?B?OEFGTTduaGhKd2tpTXFmWGJyRmI3TWEyRG5oNHJjb3h3MjNsNHJhU3VjRktX?=
 =?utf-8?B?WmRwNjNLMWZiRFY4VXBvb2xYWXFJQ01oVWlSb3pNVWZURGRBQTZ3bVhocHVs?=
 =?utf-8?B?K0s4LzZzYWs3RlkvYnNSTlk1ZlRqaXprUWx3KzM5ellIb3Vvc2RBOHJFeGo4?=
 =?utf-8?B?N29Mb0NJbnlqbHpCVnU3eGxaeHJkekovdDBPTGJNL2tTUkRuSEY4cVpIV1RC?=
 =?utf-8?B?bGx1RnB6RDMrZGxCUmNaT092OFFBNFlXcUNRSndrd2N4aEpyeHk4cEM5c1A1?=
 =?utf-8?B?VUlJTkxtT2tsWFQrOEpqNFFhRHhSdlBUTmxMR3o4MUxWSk0zNVU3TGlhNS9l?=
 =?utf-8?B?Z3RKMWNrUVR5eFBtbnI2dnVjNTNxSzRNZkg5dS90VnArMW1xeGk0ck4wUzcw?=
 =?utf-8?B?dzRJZHJGVUtKS29lWFArS2ovTStrZUxaNHNadUhEUXhZSTFIZ1Z1MlpGY3lU?=
 =?utf-8?B?bjk5ZzZLMjg4akVSU0NtQytRQ2phZW8rMzFQOERlMjU4RGJ5MCt1WEJIcVd0?=
 =?utf-8?B?dm8ramVHRGFWbkh1OStGWlAybWVtRlpSMmlDTzcvLzVNT1pEWlRlRDh2SHZx?=
 =?utf-8?Q?BcMXzV5OEO1sx9/llr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d511da62-0dae-481b-c055-08df5b6d2b85
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:07:35.1602 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OVztYZp3t5Csuk30qDl7TP90yJexdLwvXmRNLW+SKyj6xbzCALRAwRZFm6kGTStF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4473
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding Timur as well.

On 12/16/26 03:22, Craig Andrews wrote:
> On 12/15/26, Christian König wrote:
>> No, with soft recovery VK_ERROR_DEVICE_LOST is not expected behavior.
>>
>> Vulkan doesn't have a concept for killing only parts of a submission
>> chain, so the current behavior of only setting -ENODATA on the fence
>> which has killed waves is already correct.
> 
> Thanks, that's helpful; however, two things still confuse me:
> 
> First, the kernel already returns an error after a soft recovery in
> some cases. When nothing is queued behind the killed job, the next CS
> ioctl fails with -ENODATA from the drm_sched_entity_error() check in
> amdgpu_ctx_get_entity(), and RADV reports VK_ERROR_DEVICE_LOST. When
> one or more jobs are queued behind it, the error is not seen and every
> later submit succeeds. So today the result depends on queue depth. Is
> the check in amdgpu_ctx_get_entity() meant to fire after a soft
> recovery, or should it ignore -ENODATA?

Yeah I realized that as well while writing the response.

It is quite inconsistent but makes sense from the technical side.

> Second, if the application is meant to continue, how should it find
> out that one submission did not complete? As far as I can tell, RADV
> waits on syncobjs, which don't report the fence error, so the
> application gets VK_SUCCESS and uses incomplete results. In my case
> that was llama.cpp silently producing wrong output. Is there an
> interface userspace should use for this, or is silent loss of one
> submission the accepted cost of soft recovery?

The syncfiles framework has an interface for that and syncobjs can export a fence as syncfile.

We have proposal patches on the mailing list to add a proper interface to syncobjs as well (IIRC I've updated the link in the TODO list for the item), but so far nobody implemented the userspace side.

>> We also wanted to drop soft recovery and use queue recovery instead
>> exactly because of such issues.
> 
> For Polaris, gfx_v8_0 has no per-queue reset, so I assume that means
> a full GPU reset there. That would at least give the application
> VK_ERROR_DEVICE_LOST.

Timur worked on that but I'm not sure what the status is now.

Queue reset is basically soft reset but instead of resetting just the currently running waves until the fence in question signals with an error we cancel everything submitted by the same VMID (e.g. application).

This is more consistent with what userspace Vulkan need because a singled canceled wave could can crash the submission behind them as well.

Regards,
Christian.

> 
> Thanks,
> Craig

