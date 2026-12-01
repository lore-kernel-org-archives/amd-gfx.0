Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D20606A338
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 14:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t68ujX2B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0FBB10F992;
	Tue,  1 Dec 2026 14:43:30 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012051.outbound.protection.outlook.com
 [40.107.200.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 994FF10F993;
 Tue,  1 Dec 2026 14:43:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bWwPDTM87RyeKNUP8JB8c6SSDtOYX30ntiA/Aag01qVzAbWBuMuXSvtFgKw/2Ghlbss2le++pa+mX3HLnTKijeFSIgk0Mxp7d4WrttyAMCwtM8Rz93JgBdd8zayB6vymqJp04L2jPV/GLXaVJShGkLuw2OXvNaO0x2GEyJepIXHHjT7QxevKVYIfGi+bLaXrtr+Y9iB5UnYf8N7w2qENB0BxSW5N07z48eRjVDqFTmiWWBjqofCUGQJpDgnBNmFiXCWITDD1Px6Vcwwj9wTqvJg97F6YR/isXWPtAS0UMj+FV0bPTBJtEypNejl7ULvYq8oHUgjaNshSooEXxjcOFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0lQfldh7MGEdrwiQ1js6tc/meDkqAw/RgLXY7kX43cA=;
 b=eNfYRCeZ3yuguPct7a8V9uwCQPSpnIW8usvu8aegcTItmsuDA72ubsZSIYZH7PnJ6ceowly80BJD/0aYy2hHGDlixuqWGaLzyYKx9umbFMGXGoLo7V3IOOW7fQqnkhyNZiPi1hYlU0Z7QV4LmQk00CbYFm9eflXflpzgTdrPq1tSbUjGjxlg6SZCbgisiv5OoU9RcIGTopkqNbdJjupbFtofB2n68siZRWoaxY9p9ZgmIa9N+QiZKbwT13lfoq28Ho1bXnvw3g3M7qGZkmia93qxpu1FSkOBkM5lD8K2AO9jJcg0EcUQuBG6hnegyxF6caC2A3q00fNd1Q1VIA4vpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0lQfldh7MGEdrwiQ1js6tc/meDkqAw/RgLXY7kX43cA=;
 b=t68ujX2BE2tmdFd9FHTuUqbWFG9C7j8wu+EE6BaMBX9rjCD3hGcx7hW5O7O6TFqNDlJnttsno9l22IraeL32bINGaA8VVzUfjezIgtSLTXnUyKrox7GLtm94m37MBs4N7OW8MAREiO8wzBmTaioHHfdqVhC3Er1yZ0ee2q8fCcY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB8413.namprd12.prod.outlook.com (2603:10b6:8:f9::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Tue, 1 Dec 2026 14:43:16 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 14:43:15 +0000
Message-ID: <4a368c66-4042-48dd-a089-6f24c0074c40@amd.com>
Date: Tue, 1 Dec 2026 15:43:09 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/amdgpu: Fix timestamp misordering
To: phasta@kernel.org, Sumit Semwal <sumit.semwal@linaro.org>,
 Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Shahyan Soltani <shahyan.soltani@amd.com>,
 Ruslan Vagner <rusya92266@gmail.com>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>,
 Gustavo Padovan <gustavo.padovan@collabora.com>,
 Chris Wilson <chris@chris-wilson.co.uk>
Cc: linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 stable@vger.kernel.org
References: <20261201091712.716354-2-phasta@kernel.org>
 <20261201091712.716354-5-phasta@kernel.org>
 <64705913-aeb2-40e0-9ebd-5a22da974ce8@amd.com>
 <8707fa1a4a42139cf0e0e1d6b7d02ace68c824d8.camel@mailbox.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <8707fa1a4a42139cf0e0e1d6b7d02ace68c824d8.camel@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL1P221CA0020.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:2c5::7) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB8413:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fdedc6e-5b2b-4ae3-0ee3-08df4fb96ec2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|7416014|921020|56012099006|10067099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: g0o6mOiUPv6hLv9imKRhua+ihsihlcx50aOCkgW6iLL8+jvfbRIxNLqL8uXqu9SLxZ+8FL862Dh1tGjJhViLHGzCw8FRFhNHO3DbPZvVYByA0JQzcpr9dblt3gbzCnfoB6kJPfvtlwgrDxrtbpkDUIBSiQjU9kBE6fX4q6EmG9gyzcSEs3MXYQvxI1E8oMIvjLvazroKiLCr98nY+UtwiURvQ6HnOq2+aAKr/mt1dsR/dhRx39SKslg75SsKyTIU9Y9ju9a2L12l8ldjni4MWbrEpnH+SldoUbq5mGj/NKiKrOanJjecZOkNXqTYmGvSa7144QptkqO6dxwZ1bz1ahk7wvenqIl9hajuJY3dWnVlPl+0CG5oYY/amXlNCQXKZu4KIcJeuGKEJH5HNIo53jNralYVdgRo9d2U9RXvjtDIA/7rpv0tpVLKQDiYh3raVWyrR2PaE+dn+HuMskmGkA/sILK9lBMS0gFDbbd4YRGwnJHcnHMMTQT8o04WqEyCES95WD7lfCS+U8g4kVD2PCw5hVxH2Le1uVkMoskvrE5sP98brQkG6Y2edZ/T88ClHN3eMAqFBHlL1jPzvBYwsDXEqNuK+OAdgXqakzf+fbhoY2UOiu8+sRUqUgfDEZ5qsK7ax188VZBcpQcsvTL/UjLfOnDJklcB/h4B3UpzHz4xkfXYKJ6XCpQsS9PgRZ9cU6EQaULb68hWetljKjFWdA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(921020)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SjR0am9sSzhpVVh0MlMzaTRrcmZOaXZwU21GbVpCa2ZEcDdsL2w4c3d4dFds?=
 =?utf-8?B?WlZSVDE5eU4yZFA0M08xQmRRVCtzSmRhYWJBZmRoa0dVZGhzUFlyY1R1Y0ZL?=
 =?utf-8?B?eFM4a2pISXNMM0RQTytlcDNpMnlmdmdFNWJPL2Z4MG12SWNLRlNKTURpWk14?=
 =?utf-8?B?dGo5b3lXelpZaTg1Skx5OG52UU5iWDM4UFN3R0VkVnp4UzJaUXJPaFdtY00v?=
 =?utf-8?B?UEI0S083d3FvT0lYMldTTmwxUERBejNzSS9pS1hVVU1KRTRjQ0xaK3hyaHlj?=
 =?utf-8?B?VnYzbmNpTzE2bjlPaUx3VTMvWVZLSWtKRHR4Q3ZWb1NIRGpHeDluYVFnNXVG?=
 =?utf-8?B?WWVrSGRKTEw3UUhpWCtUMGJWNFN2djBxdWtQNlppeHJnUUhFVE5SZEhvWWZi?=
 =?utf-8?B?ZjFZOTR3YStDU29YNTRqRENRNzRPbjJCUWtRK20zUXNKaTFSVHF0MExkMGtt?=
 =?utf-8?B?Z1lPTWNIcnZFV1FKOVk4ODhEdnVUS0NoNGEwN2hkR29ZSjBBU0M1ek5MbHFF?=
 =?utf-8?B?ck1ONWZjdTZVemtHZWd1V1Z0RlUvSFV6NDdFSGNLRFVpblgyMkZRL011cEFD?=
 =?utf-8?B?THdxRDRBQ05oenBuVVU4QXc4VDc2S1Q4UGJib2JDejVlZitQWmV1Q1ZON2pQ?=
 =?utf-8?B?blBQSmFleEx4bDlVM0xia1NTdGs0eHhoUDJzbEFYWTl2dzhNejhsTUlVSm04?=
 =?utf-8?B?UjVSRjB4MG9KTHMvZXpVSkFwOTJhUzFMK2picklHNXJlZkR1Qk5acmoyWndH?=
 =?utf-8?B?dWR5N0pkbWg4SGp2UmYwQkVRU3VYY0ZubUV4VHFZekdjV3AwMGExdG5MNWZo?=
 =?utf-8?B?b3NjS3JxWTlHWDdHTDlTTnJ5WlIzZDNtUFZ3NVhma0N3VnFrV2VRYmFXdWxE?=
 =?utf-8?B?aU5ENzJPVmlzbkpxUjQxeDZPaFBmVXNIeDFWbTBYUUtXclFicmo4YTE1N1A2?=
 =?utf-8?B?ODYwcTc4bzVKWUVjZm5sV25veXUrVThteDJNSmhjYzA5Q25uWHc2eHVLbDcz?=
 =?utf-8?B?UzFMRXNiYzM4MllTUGNZMGgvQytGR3hrTUZLM3BVa2NZdmJIa29NK1ExS3U1?=
 =?utf-8?B?cWxYQXR3L0pwaFZzMmJSOGJadGdpR2RieEFnNDVabS9hZnpKSzVZRG9FSUlL?=
 =?utf-8?B?RmFGdjlMSTAzN29xYk43R1V2Y29xMldVb3FybVExcjNiazBiYk9YRUZubFRX?=
 =?utf-8?B?ZDBnd0NORVIyd3FMUEZmYWdCaGtFSWR2L3k2YzJ2NnRpUWd1MitNbEs5d0o0?=
 =?utf-8?B?ZGo2MDRiOVFRS0VsV0QzR3l0YzdaSDEvNWp6RnBSRnh5Z1RMNVBUTzVpY2Ex?=
 =?utf-8?B?bmtqbm0vK2FvYnpFNDVhZ0ZIUUFVRXZnQnFmS1ZuTE43bEUyaWlWQ1c1YWxD?=
 =?utf-8?B?UWIyS2lUaGlacjl4UlhFaG9qWVhIeDMvODA2Mzh2a1RHZlZZQXh0MUZlelJy?=
 =?utf-8?B?c0VOcWRFTHdVelpDVmZNdFlraVR4NGQrY0xXbG5mQWt2angvVXlCMTlyVkF2?=
 =?utf-8?B?Qm9PREZMS2d3aEFqM1RQM2FYRng4T1dKbEdRRW14ZEhjUFYxMndJZUdWaVdl?=
 =?utf-8?B?SStMZzhyR09GNHRnU3Q3RG1lVGQ3UzhNY0M1aUNCclhJOEpvaE1GK09tUitx?=
 =?utf-8?B?TGF0QlVjWUJGVHc2NjM4Sk5PUldqTGlvWmgvZHAwSk9iMWo4ekRBdWhRelBL?=
 =?utf-8?B?NDM4enRYVzFaSGhHWUMzbjQxN1pOMlFZMTJpeDlSZjcvY1YrazRVZGlYRkNI?=
 =?utf-8?B?MXVzWkc2TW9IVGJ5c3M4eVliSGdCREwxSWR4NEpKcEtFRjcydzZLSGZ3bjRQ?=
 =?utf-8?B?OG41NHRHUlpJNGdjS3kyamxFSHErY1RMQlNwTHlYRzdlQUU1bG5KbjBmMHNo?=
 =?utf-8?B?M09ibU1VQ0tNemZ0Y2FEMHpSdWFEZGRoQkkwRFR2MFVObWh6Y3pER3BqeHEr?=
 =?utf-8?B?SVRmcHE4cXdCdHpBRW9XZnREbGhlMEcrWEtFSmoyMTZvMURuR2UxQ0wrV0FV?=
 =?utf-8?B?Zk43TGtJVmNrMXFKRXFwTTNxelZLWXVaT2E4Yk45a0NuYlp1Y3Uwbk96eHdq?=
 =?utf-8?B?K3hMMUROSHplZlVBWm1zYnZUN0Y2YlErM0hGdmc4azAycko5emhGNGNmZ0Zq?=
 =?utf-8?B?NmlhMkdmcFVCak5QemdCWUtpejF0Vzc2SHd3VzV0SXdRWjJJUWt1MEpUaU1t?=
 =?utf-8?B?L0V0N0NiMEZLV0Ezb0xVemd1SVhIM1ZFZ0FYVWFkVjE4dmFBelQ5bDh6UGo3?=
 =?utf-8?B?ZSsvVy93THB6MUN2MHQ3T09yZVlzU1Q3WUNwQ3Qyb2k1a3d0S2QwMi95aWlm?=
 =?utf-8?Q?SEk4dv9jsP2argEVe+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fdedc6e-5b2b-4ae3-0ee3-08df4fb96ec2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:43:15.7830 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EPz6gnAdpEByiH50cKHUq/cM3XRbJdvsa/PeAm/yWGXGf5BfPUfMW4v74OJT6ww/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8413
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

On 12/1/26 15:18, Philipp Stanner wrote:
> On Tue, 2026-12-01 at 15:10 +0100, Christian König wrote:
>> On 12/1/26 10:17, Philipp Stanner wrote:
>>>
> 
> […]
> 
>>>  
>>>  	/* When the fence is not even scheduled it can't have spend time */
>>>  	s_fence = to_drm_sched_fence(fence);
>>> -	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
>>> +	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
>>
>> That one looks unnecessary to me because we don't really care about the timestamp value.
> 
> You do care, you read it at the end of the function. It's just that
> coincidentally another memory barrier is in between which should do the
> ordering.

Yeah good point. That is actually the reason why I don't like the acquire/release API and prefer the barrier API, that was just so much easier to understand.

Regards,
Christian.

> 
> I suggest we do this formally correct here.
> Originally btw I wrote it like that because the entire code can be made
> more readable with two helper variables. So this code here could then
> use the new dma_fence_timestamp().
> 
> But ultimately your choice, since it's your user whose bypassing the
> API here.
> 
> 
> P.

