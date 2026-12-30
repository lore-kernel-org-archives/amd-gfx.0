Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75448606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 01:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q1Hx45A7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12BF310E2D1;
	Wed, 30 Dec 2026 01:08:09 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010037.outbound.protection.outlook.com
 [40.93.198.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9681010E15D
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 01:08:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nfcd9DqXBLUhwEo6Xz6YBqRm8UXkeAfK5LhMBfsieLKf5K+GFzJKPByPBUW5J18UJEu7lG317k/LDjbOcLCbYJGc6oR02KWbnJ4Eyjf38L+8FlnS0WZohuU1iqSF0wYfTAfYfMxPAhzkQw0LHXIpxYnNiPxGGl7vAKWnrRAcox9T25Zqz80ffm6zKPqq4a8qjACToDZlRwOTF7d9j5xu4q/QejfxpBQq4BIeP64kWu+5D7MYpnXjYXVT8WVUvnK3imLxXhfn6YgBB0IiJvUynDOMui87g86Vqfrjpz6izx5/wSPGqhSOdFuibIDgnuhC6DstIllnRZOxaX2V/i0UNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CSae7ZqhIkSxy6YfPYyBBGo3KfjS8yNibFbkGT8u9J0=;
 b=U0dH5qNo/IYkgecMw2gxDmswlZTUrPOA4ns7uwvp9hPZLH+B1N9Jf+4GYwqT6T85onK4TbgnuRsSsEXGYvYl1L/1YOFdV/Pe/10lVHcgTewvEKVeqBgTAJr3gsgr0Y4VpNQ4By0fEPbrmjtROlo0X5Wb20UPYwjC1NhNFTMXaUNDJWND9AYmlAWwHzYxFRbAPQGMReSjSx1nScmGq5UaStYWUODedGqGCw0bt5f3bQL07kWR9VTFPHszb9bwwZu+os2AXIXF1f8dyDDAfE9Xro1Te3o/m8J+v2Pw1g1x5YmHW5TIS55sBk4d8jym7NoqEfON08XyB17YzHwBpe9ktQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CSae7ZqhIkSxy6YfPYyBBGo3KfjS8yNibFbkGT8u9J0=;
 b=q1Hx45A7e68SOm096BMwcxu91yrQ6GdM/5Hb+U+S4aubm5IpNtrVwxoGpdAEj9yWG48izdiZAz+ExEkMbyYZK5gNvjgN7hkp8/cKHO7QfAe3qpglW058f3Gy0iXmdF59Fc2alphPMxcPVD3LgmISxJEDyx4QcI4wj7zHaqRGJB8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 PH8PR12MB7351.namprd12.prod.outlook.com (2603:10b6:510:215::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 01:07:56 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 01:07:56 +0000
Message-ID: <b389fa67-4c77-4262-8f28-b63e0b6a7db0@amd.com>
Date: Tue, 29 Dec 2026 19:07:27 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Disable unsupported signal scrambling on
 old DCE versions (v3)
Content-Language: en-US
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 =?UTF-8?B?Wm9sdMOhbiBCw7ZzesO2cm3DqW55aQ==?= <zboszor@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, Dan Wheeler
 <daniel.wheeler@amd.com>, Alex Hung <alex.hung@amd.com>
References: <20261216122332.860712-1-zboszor@gmail.com>
 <8260f76355d28066157a89f8ab4a1709837545fc.camel@gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <8260f76355d28066157a89f8ab4a1709837545fc.camel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BN9PR03CA0422.namprd03.prod.outlook.com
 (2603:10b6:408:113::7) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|PH8PR12MB7351:EE_
X-MS-Office365-Filtering-Correlation-Id: e248f8f3-d2a7-421f-f93c-08df66115639
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|4143699003|11063799006|56012099006|6133799003|22082099003|18002099003|261009223027099003|261028144727099003|261102123227099003|261022105027099003|261021135927099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: bc8lYV2EQi/YETv2uiQ7O0NXnJaq91CQZIESeFaS4o8dIHWIyZcbxHZl/2r7pax+tLv1yBJ61MUOO+n8dTC7iHRx692iWlslOOC4tbVYcwDg9TgNaHygfbsDn+fHmLVj4rU8/Remr31ussOjrCnp2Z/carD/FRXomsGXvVgB+CqLZTU1AJIqAyoLMy4BKHyJluYnabW+ITWzCtP2R7/mXMvBjDaES7FOZcnzWQFEHQOL+VxB5jBpls+9be8m3FFiJggEsadCOLijP5VUV/03Vr7RkxUQIPxHHUYjY1kcjh6BsRXMeIIXRMV5DZmSQFpELcj6/STX6ILlg1DyxMKUQXJXpesHUYaGqF5osJoMD+vb1ChtC4D+SxQ83YeL9VyKFCS6NXNZkr4myDdvgH8gI8QUZtJkBBnEUHzbyzE/QVaXZMCj8N1xGGHD1TGtPd088lWAyjpm8sh4tKys3/mK+WOdVpKOriUDhCqbZ2SCdhQYMF11DJ2BuNs8FdGeqNO2GeWe6sQ2UMTudREEVsJCkgGni0Xw8aUoMZglnt6u2LjgZOf9NJWYuTW3RVXo7nxmuoms5nFGZhXgkQ9wo/Zdnlb01FJUa9x6n5EvypmxWL96h4ioyXgb9jjsJLTX/h8i
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261009223027099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021135927099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MjRzVnRQMVh6MnkwNUVXc1VqdEg4S2RPaUJmd2NmU0NTZExDUFlzeGZka0U4?=
 =?utf-8?B?SGUxeXZETmFRVnQ2ZXduZGtDZzRJa1IyYWZIZUNGNUJ2dDVDY21qNVJKcS9M?=
 =?utf-8?B?V1V3V0txdDdoSVJwTGNiNFVHRE5vbXFKMFloMnZYbS9oWDRQUllXY3hoUStH?=
 =?utf-8?B?MnI2Y015dk15TFJxamZCYW9BUzJzc25uTUdhY2F4bnZKQ0h5eW1KYzVXTWkx?=
 =?utf-8?B?ODc5b1dtNEk1Q1ZVQWhZQlVudWJtS0VmSmdrWmdDWm5uaDcrVU9VT3Y2YlBZ?=
 =?utf-8?B?dVBEUnp6KzhXOGV1WUZPN2hJbkxKN1c4R21PTlFTdmZpeTlTTmFYZ2dlbjA0?=
 =?utf-8?B?b3FJWDNCMzFhdzBGbXFDdDVQTVdPWjlWOVNONjFqYzRWcVpNc2Z4MWVGcHox?=
 =?utf-8?B?RlkzR2hOcG5RSER5UEx3RGNxeXEvbC9qNWhkZmZiaisxWVJYMm5IOER3MmEx?=
 =?utf-8?B?V2kzZUM2WkF2U0NOZlpqVDE4dDVpMkM2VEh0VEhxQWxJL29xNGJTeVgxaW9V?=
 =?utf-8?B?ZHZzeVpxZkpTY2VDYW5VeDRBZ0tKQ2FtTmdGYzN0M3M4c1ZqTDZ1czFXT01S?=
 =?utf-8?B?ZXRaQ0xQMEJBM1ZRYngxTGYxT2JJaHlVR0JrODdRenhieDg5bzI4VmFrNlEx?=
 =?utf-8?B?Tm5KUkgyN2VPcGo0TWx4b3g2cHhOUUhrMkQ1U25lYUlCUUl2RTNoUGljcHpr?=
 =?utf-8?B?dXV2bUZYMUorZm1oQ0NjdHZhbmtjMGhyemJVWWZQUDNOTitoS215RUlBOXVp?=
 =?utf-8?B?eHl3S050UTlRbCszUkx3M05hREhkU2ZuVjlLZitLbWlHSlA2d1NQS3UydzFZ?=
 =?utf-8?B?YUE5UFFEbUpxQVRMMXZuWnZjcDZmVFByN0FTcU5qdWVkNjUxaDFEakhZTEZN?=
 =?utf-8?B?bm1lSDBGdXBtL2YyZmZPRlRoRkRyRU0yVWNBTWNGWldqN2VZWEplYy85NHND?=
 =?utf-8?B?cXdlOFJ6NEFjWG5ocDV4bUY4WFFkRTZNVnY1YzR4UVVIOUI5ektuSXkrTGpV?=
 =?utf-8?B?blM0NWtMSk82TVZnZnFSL3UwWDNkZVV3RDEzQVN5aGFwU3hmZEtGWEpHRVdV?=
 =?utf-8?B?STJ6ekl4NjIwQm9wbDJpSURRRmN4ek96a2Jpc29kdHNvUmhCVTJKTk82dVFV?=
 =?utf-8?B?aitKb1VtWHBvZEZ5bzhObjdjYi9FL1ZCNWppTS8zaTI5djhnaklNMFRXUmsw?=
 =?utf-8?B?N1ZEVFBOTjRWeGFvZ09nVkdhV3lPc1RWRHpEc0tBYnZjdTBqL0xDRUcwNllT?=
 =?utf-8?B?UjlveTlEWkhtVVpsV2N2QkhSb3RKZXhobkFKVEZaWEJDNTFPSjJQYlRXWUVz?=
 =?utf-8?B?SU9JL1YweE90UkthVkgzVXVWNVF1VUVaZzZ6TlB2VU85RGVoQnRlMThNVWpM?=
 =?utf-8?B?OFhtYnpvd0V6QkV5TktqL3ZJOXJTNXhOYXJ4ZytwVTZDR0tiZXRlMDFqRmhO?=
 =?utf-8?B?cW8wZk82T2pJZWc1d1E0eHAzWml6VVY1ZzhyREpwZmpUT3YrcUdETDJPSjdV?=
 =?utf-8?B?WVY4RWk5dURSbm44QTlvd3M5K00zUHNVczJUNWVsODllMk1RNEs0b25LcG9I?=
 =?utf-8?B?MVhJTStMTTVyMVpmWElVUXR4OU11bG5QcUtJaXAxOHF2TkZLNTNtYmM4b0ZY?=
 =?utf-8?B?UjRpSkROeDROKzlDWWJDTDZjNnVxNTFidTZSeENyaGt1bEF6TEdMZjBGaVNu?=
 =?utf-8?B?YTB3YmN2cklPS0VCZVRYdStQWXJFdE9McGI5OEIyeThOTGpZYUVIdGRScEln?=
 =?utf-8?B?bUlCaDhQSG9PMTg2aTBOM1VGQVE4NFhVNnRobjZZRlFrNUpVQjVKZklDRzV2?=
 =?utf-8?B?SzNtODhoQWVsNllOK2NwNDVCUGVaZ05ZeEVEZEVpT01vUkJDZDQyeWVUZ1FY?=
 =?utf-8?B?aW8wb3ZUSGZxR1Zqc2dtWmZGQ3h3UGFaVFRhZlFVWWdGNWc1VzBRZWM5R0lV?=
 =?utf-8?B?QkRqamxSVDZHMXFCRjcwZUtKSHJQeFl6bk44TzZWVmFRNzQwNGR0RXQxRnJv?=
 =?utf-8?B?NU9nRUc0MmgraGlMclNwN09iRTJhMlVmS3IySUFFdHJQZisrTFBoSGFxTGE0?=
 =?utf-8?B?T1liMzkxNUJUd25ScER0aUoxa2pGWWtCdDI5Zmx3a3ZzWnFmZUVvWEp5dG5k?=
 =?utf-8?B?VSszVmFOa1c0WGtzNER5a2YzaGhEeHRVZC91V3VnVlBSbU1hcDlhaTJreTk0?=
 =?utf-8?B?RDZ2bkcrdHZQVktCWXNFNlBpb1Y2V0YvakJuUnRRS2ljYnRFcUhURXA1OU1C?=
 =?utf-8?B?Q0FURzR3KzMyMHlwWTJ3Z1J0V0lwY0ltR2huSGxMSHg5d21SSzM2RGRIMDhC?=
 =?utf-8?B?cHN6Ym5hdGIzZ3FsVnVqalV2Rko4N0JwdHFUSk4rUHF3RmNZaC9Gdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e248f8f3-d2a7-421f-f93c-08df66115639
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 01:07:55.8945 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7oEvf4X9vx2bWbhLQLV7Kt+NtXvwTPMx8xHYPnQyghyQPa68pLD824hXXDosrqs7WozGk1ZS2v+sBxiV1FZSPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7351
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/26 19:03, Timur Kristóf wrote:
> Adding some people from AMD's display team on CC.
> 
> Could you guys please pick up the patch below?
> 
> This is an important fix for DCE6, DCE8 and DCE10 that makes those GPUs
> work with some TVs. Would be nice if it could be backported to stable
> kernels as well.
> 
> Thanks & best regards,
> Timur

I'll get it picked up, thanks.

> 
> On Wed, 2026-12-16 at 13:23 +0100, Zoltán Böszörményi wrote:
>> When connected to a TV with this capability:
>>
>>    Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
>>      ...
>>      Supports scrambling for <= 340 Mcsc
>>      ...
>>
>> DC only took the TV's capabilities for programming
>> LTE_340MCSC_SCRAMBLE = 1.
>>
>> However, with an AMD Kabini based miniPC from ~2013 (Zotac ZBOX
>> NANO AQ01), such TV cannot show a stable picture, even when
>> using a low-ish resolution.
>>
>> In my case, a 2026 model Samsung UE43M74H pulled the HPD signal
>> low after ~7.5 seconds, then pulled it up after ~1.3 seconds,
>> resulting in the AMDGPU driver to tear down and re-program the
>> HDMI signal, which in turn resulted in constant loss of signal,
>> with the TV finally announcing "no signal".
>>
>> On the other hand, with kernel 7.3.x and using amdgpu.dc=0,
>> the picture was stable at the TV's highest resolution, in this
>> case, 4096x2160.
>>
>> The same TV in another mode (depending on its "Input Signal Plus"
>> setting being on or off) does not announce the vendor-specific
>> data block, and the highest resolution in this case is 3840x2160.
>> Both DC and and amdgpu.dc=0 generated stable picture when this
>> "Input Signal Plus" setting was off.
>>
>> As pointed out by Timur Kristóf, a TODO comment in
>> dce_stream_encoder.c
>> says that LTE_340MCSC_SCRAMBLE is a new feature for DCE 11+ but
>> it was programmed unconditionally for every DCE generation.
>> On the other hand, dc=0 never programmed it.
>>
>> Change LTE_340MCSC_SCRAMBLE programming to do it only for
>> DCE 11.0 or newer.
>>
>> v1: Narrowed down testing on DCE 8.3.
>> v2: Cover DCE 6/8/10.
>> v3: Use the Fixes: commit suggested by sashiko
>>
>> Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
>> Assisted-by: LLM
>> Fixes: 4a36fcbaec4e ("drm/amd/display: correct stream
>> LTE_340MCSC_SCRAMBLE value")
>> Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
>> ---
>>   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git
>> a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>> index 362a3c6ce7e3..2d4c2c0c98ba 100644
>> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>> @@ -1617,7 +1617,8 @@ create_stream_for_sink(struct drm_connector
>> *connector,
>>   	stream->dm_stream_context = aconnector;
>>   
>>   	stream->timing.flags.LTE_340MCSC_SCRAMBLE =
>> -		connector-
>>> display_info.hdmi.scdc.scrambling.low_rates;
>> +		connector-
>>> display_info.hdmi.scdc.scrambling.low_rates &&
>> +		sink->ctx->dce_version >= DCE_VERSION_11_0;
>>   
>>   	list_for_each_entry(connector_mode, &connector->modes, head)
>> {
>>   		/* Search for preferred mode */

