Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D360B606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 13:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2XO++q8i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73E0510FF25;
	Tue, 15 Dec 2026 13:37:35 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011059.outbound.protection.outlook.com
 [40.93.194.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F393F10FF3A
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 13:37:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sdi7hmQthj3jVX65u76YKcZNSe0i1UMiIOdfxrTnQxdGaoAtf104CZq8gcQnSuyYIQ/cNUpRwoG3YsQOTwia8uAyMpAV3Itam94zK77jMcuU1xyJaoj6LFUn4cwmZCWtP2nkgImr704viKxk9+Y7xcTfyFiI0CRo+7EtJgCWRZ+cQAzMcOrnMRVFiFgHPrxtsFLIGs7fGrQXKZydZBe5XmrH/WNoxVW+64yRCEqTnmH3+W6weSsUX0LmYvBahPbPYIY2Vq4XDtbI1cCpJ29Qv4PIMQ+rdZysPM1PluQWbIqXYLVVOo0QK5JwaiSzhn/Is8EWOgu50f2WQ4Lsea20SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IxKB4XyAH+WTQNFpVIAwYILoyz0jhgMiI2mlU3clIlA=;
 b=YYu/cZ80ql3gwX1y916+rZhwhN5vjjmwJFa3zQGBTfXWGyzhD8shSvLCC49aN8nqbTQfBvuBOEBuFKNS2BGw5k/bygmQCcgHX3id2lCV/6237TC24VbTuUuO/k7OAJJOPkIqV4BsazDBDG13pNTtr/Dbkq89BRAL/+E07EJEDgqlHR5EsWe6tdvf0mP3L6GE+jxromCgbFErNcX4mXBFAztzU7pYRrJE5YtDMKlrwJaaaJSwEZlVDHNvcYdAhZFKa3giJ7Lgmo8tNmU/RaMnaaB0ZXZAOoxODMhUGU3z3EWPXic6zFt3BMqrDMwWWX1B+f3gt1xpaxAxdE71Y0dFng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IxKB4XyAH+WTQNFpVIAwYILoyz0jhgMiI2mlU3clIlA=;
 b=2XO++q8i1V7RgHuzr8n7H2s21iPnuK9+h3mh94oPEa6xYh4pBYJGFJjZ0V71ULb6YaQEmAiYRxp7fD5uYmBz4ifrLipNNJLFV2c7maHTg8UTY5lEXgmbl4A180ZDMQsTl6rRkwpBkF5Iwt3xK/4JLY/aejLtTX9AVMfLZJhs9hU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by CH2PR12MB4245.namprd12.prod.outlook.com (2603:10b6:610:af::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 15 Dec
 2026 13:37:25 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 13:37:25 +0000
Message-ID: <c804c3d1-6046-4909-b0fd-102c4d2dc222@amd.com>
Date: Tue, 15 Dec 2026 19:07:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
To: "Milinkovic, Dusica" <Dusica.Milinkovic@amd.com>,
 "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Deucher, Alexander" <Alexander.Deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
Cc: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
 <b371ad4a-6a15-4390-b016-3fb7bed3f799@amd.com>
 <BL1SPRMB00087702332681D89CD370DAED5F2@BL1SPRMB0008.namprd12.prod.outlook.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <BL1SPRMB00087702332681D89CD370DAED5F2@BL1SPRMB0008.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0066.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::11) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|CH2PR12MB4245:EE_
X-MS-Office365-Filtering-Correlation-Id: 7cf9a94b-cb34-4357-0fc4-08df5ab08d42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|10067099003|6133799003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261009221227099003|261026121527099003|4143699003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 11vwDO9R7hrAMzEgBSErd1QcsG5XfP4Tc6Kp97+rHJd3EuefQM4MBLqfaMhiAFS+XZnkAM2TkU93G+w6O3BXrf09TWfKtwD7N2heLZfy7FIXWIPjTi6wvFYt0wMZFafaQaU/l4cQHLf8v9XMs4Y1fhEqTLLw26GKT4Cqis9HeCurnlLKcymvByjYLxT2d7ngIXG52mHB4jQp3X4Vh3p+zLTWcudvyb2gIQzhfggGHwkWSbRNDqemU9AWJlw+qniNiFynb2flMHGAXZCX+cOXcsIq1dGvie5d5IBvn6LHOveridBJssXrQgF27Y+k8dzHZAIc/X0mf3HMBaH/SZRrgZYr9me55c3734zG8ruFtesHz6LgupLvFc5WJD5POiXK3iHaMevn9h/BtDnuH42WvLrwju7uPGBn8GWbNV6iZffhXPcbEfqQIq44VKyPRWe5+adB+W0uM8qBZCBPFeBIN3STHkYApEoTIxMB+tIKc/q5QFg+4l+XLWTtFIRqfi4BoIbkn3DmL+MYTZ6IKO1wUu/TNs09veT8e+3i6OBwtXZBXSZTT4I2WIe67+1zRw4jW8TKWzLPGJGEZwZhBVAQzBj5aiUcILgXt9PNALGPnDnfV9j3HHUu5SFkCN5VQ7Ddd1xfx41fzSRR381O/rrCs+mzdAcytYr9AacamDSIWaA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(10067099003)(6133799003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261009221227099003)(261026121527099003)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b1ZMZDB5VXFwY3JrenpwcW9WUUdwN0FzR3ZHVTRaR0Z5MWNqd0E2anRsV2Z2?=
 =?utf-8?B?cmY1UWNmajJpa1ZKRGhxb2NMcFErQTVUQ3hGTy9tY1Q3RU5tbEtTNURrb0tl?=
 =?utf-8?B?NnBJWWpEbG96NTNwRkRYMmFLTVlWblVaNTUvVDJXMUZHV3RXT29hVnFWV25X?=
 =?utf-8?B?Q1BNdy9lYjlPamNjUTcrUFhRSVZxeUxEWDZCSXRMd0VRdVFUQVdKZWxub2VY?=
 =?utf-8?B?c0REVGJTMUJkY3ZLYWlnZGRwOUlIT01BYjJSSEYxcUh0YUJrY2VydURYWFhU?=
 =?utf-8?B?dXJlVUJNdmxxbTFGbVdFYUtwUnFtUStLNXppaVJuTXZTT2MzWU5HUUZPYXlT?=
 =?utf-8?B?UWUwalYrSEpmMW0xUVJUaHZNTFZ0TFQyVTlpYkZZTXk5S0MrbnZGRmZaNE1h?=
 =?utf-8?B?RjVkOVFRRFB0Nm45T3Bxb1dqN0o2UmkzV1hzVGdiNGRMSWlDOGdnUldwNWV0?=
 =?utf-8?B?WFE2QjZsZmM3WDFNTThoTWFaVWszMlRBejAvTTdNTTlQOE4vRUFFQXlncER1?=
 =?utf-8?B?dVZpSFBIOVZka0dBYnBMUHlyUDFITVltZUExT2RYSEhtKytScWRrdklXTkJo?=
 =?utf-8?B?Y3phV1ZGQ1FYWDFCeWxOaVV6MlFhRzQ4dUpUYUZzaWRBeTBOVmtKbU1rdFBS?=
 =?utf-8?B?Mm50dW9uNDFUcFFYTUNXM0dRODRFTFJSUThhTVhjQUl3MmczWEd3VFhaeDR4?=
 =?utf-8?B?aVVTUXQvME56djZ6T2lRQUNJYkdpcjRncTVPRGp2SWpNZjIycWJzd0RPb1g3?=
 =?utf-8?B?Smp2bWVuS0NFT2p1UTlsb3dUUFFRL2J1MmRYYkhUdjNSOE1mVEJKWXRpcDI1?=
 =?utf-8?B?aFpOZG0rRDJrWkZpQmUweDRSTWY3amo1b3BlVkQrVGo0bm5VMmphdmJPK1dF?=
 =?utf-8?B?VUtUaTRMU1Rabm1OVXpaY2p2NUFxZTVOTVFUbUR3eE5ZbjZiWk5UQi9nVGt1?=
 =?utf-8?B?NE93NHNwMWJHYU5zaG5QRVlpK2pSam50RGtuODFBbGh2Y2FqMzM0VGJoQ3pQ?=
 =?utf-8?B?Y1NUZm02c3JQMVpxYUNtelhDNmtuU1RWN3BHVHpCTVV2bEJhRFpkdDg1RDlU?=
 =?utf-8?B?NW8zZHlkNGFTOWFqcGRtS2Z3S0lhUkdUd241Q1hJeW83TEhaaXJWc3lDemR5?=
 =?utf-8?B?ZEFsVEVVNG5Ya2FKUFcwTnpTU2R0d1FBbThSdVNTOElzaUJ1a3gyS2o4MjRN?=
 =?utf-8?B?VkxhOFdKL3RYbm10Sml4UmVzTWIxUnEzYlRkTm9oMGFZeDBlbXpJWUUzL1dS?=
 =?utf-8?B?N0NETmlxMU1PcTZIVVhTVE5LRUZkdFdQUk83RWVCSkdkVG11NlF2NHArdnIw?=
 =?utf-8?B?LzJzbFZCOGJzSGFKN1BadS94a1BmYy9sVFZieC8vS2dRck40bm5kbk5odG82?=
 =?utf-8?B?THlEOHBIUFd3SmxyVjVSQ2M2amtYQkMwRHgxWC93RldGVlpUbmxlUHRUSmNw?=
 =?utf-8?B?c1BBNHhMSmRDb0xMNGxwZXZTM2NSRWhLZG53WmhyVEZGcUxZRDNUa1JJMk5z?=
 =?utf-8?B?eVREQW5rZTQ3RHcwbCsxaUhOSXFNMzBsekVnZXpEOFRISVR4clB4TzEwaDF1?=
 =?utf-8?B?NFB2WW5ZM1pZTFNkcGRyRTZmYkRHVXA5bGhYd1p0WEpKTXJmNnZMM3dQSjdh?=
 =?utf-8?B?UEZZRDFTVlJ0Zzl6QjByRGg0K0FwVzcxMU9PUWVxMVBVeThRK0Z6SHB2UUlp?=
 =?utf-8?B?Rlo5MkdLL0ZPQmFINzc4SkVzdXJEVUdWQ2pYQlRma3J0ODFIV1djc1hCcjZo?=
 =?utf-8?B?TGdGdUVZT1VXNjd6OXN0b2tWdERORWJuNnRwSHZIRkRzUytVTWl5QVVoMUcv?=
 =?utf-8?B?aCtKaVFCbUtqTFRob3hvR3FZUFRESGlIaDhhcGxDSFAyKzBGdEVuY29Bd3Qw?=
 =?utf-8?B?bTE0VmlJWm1vS205bTZxejB2L1JrQXB6Mk43eTRZMWxIQjdMb3ByUmd6K3Fu?=
 =?utf-8?B?TUFiMjB6TjZQb01UcXgvcUxCeWMvN1M1bi9hMXNQUnRtSkRQMzZuRFRiOTBm?=
 =?utf-8?B?dkcvV1FvNkFwTnpRSzhOUTJWb1FoK3Q1WE0yVGVaWlhDVzFkbmc5RThrVWRD?=
 =?utf-8?B?Slp1a3M3bjN6bXhqOVk5SDE5OVdPclJkMmoxT09ON0VhQ3BmSUt2VXNDNDRM?=
 =?utf-8?B?UHBydG9VdkFra2FwbUVoY085Nmp6MXJDQlRNbkUrREM3NnpYd2VXU0lUZ2ox?=
 =?utf-8?B?dExnc3F2VTRySHYyajV5aVFEL3ZBSlhNZHF3amtGK0lCWGtaVjJTRTQrTHBs?=
 =?utf-8?B?RE5DaGpmWU9YeWdEeWFKMXpmZ1JvVkNHN3E5Y2VISmpwMlZQWHozU3ZNZ0lD?=
 =?utf-8?Q?SioKDQ5igwLxhB4dxN?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cf9a94b-cb34-4357-0fc4-08df5ab08d42
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:37:25.4855 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dgwka+kVKM6964PuZIfWctXrnLa1HMkFrhKDTl87/6zrvvzq5o2qnVJaNkToRSvY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4245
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15-Dec-26 6:54 PM, Milinkovic, Dusica wrote:
> AMD General
> 
>> Given that processes are not expected to continue or use stale buffers after the device reset, why not just resync the seq value (ex: with
> amdgpu_fence_write) after a reset?
> 
> That is what my first version did. But, Christian pointed out that the fences can only be force signaled after the HW is stopped.
> Signaling them early also signals the scheduler's finished fences, so TTM and other waiters may free or reuse the memory of those jobs while the engines which were not hung are
> still running. That doesn't depend on the processes continuing after the reset, which is why this patch moves the force completion instead.
> 

About the resync - what I mentioned is to do this during ip_resume for 
rings of the only affected IPs. It's not affecting unaffected IPs during 
a reset. Also, no change to the existing force completion, moving it 
seems to be creating too many other problems though the right thing to 
do is to force them after HW unwind.

For compute, expectation is no client is waiting on those unfinished 
ones. They would have already exited since a reset event is sent to 
them. I don't know about gfx or other IP related processes.

Thanks,
Lijo

> The downside is that moving it touches more than I expected. Sashiko AI found more problems in v3, all on older ASICs: the UVD fence lives in VRAM, and the legacy DPM code waits for the fences of all rings during the reset suspend, which can now deadlock. Fixing those properly needs more changes which I can't test.
> 
> hi @Koenig, Christian, @Lazar, Lijo
> I'd really appreciate your opinion on how to continue. I see a few options:
> 
> 1. Only resync the seq value after the reset. That would be a small change which fixes the IB test failure, although the fences would still be signaled early.
> 2. Keep this current approach and somehow handle the UVD and legacy DPM cases?
> 3. Maybe a combination: the resync first to fix the reset failure, and moving the force completion later as a separate change?
> 
> Thanks,
> Dusica
> 
> -----Original Message-----
> From: Lazar, Lijo <Lijo.Lazar@amd.com>
> Sent: Tuesday, December 15, 2026 12:53 PM
> To: Milinkovic, Dusica <Dusica.Milinkovic@amd.com>; Koenig, Christian <Christian.Koenig@amd.com>; Deucher, Alexander <Alexander.Deucher@amd.com>; Timur Kristóf <timur.kristof@gmail.com>; Zhang, Jesse(Jie) <Jesse.Zhang@amd.com>
> Cc: amd-gfx@lists.freedesktop.org
> Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only after the engines are stopped
> 
> 
> 
> On 14-Dec-26 7:04 PM, Dusica Milinkovic wrote:
>> [why]
>> amdgpu_device_pre_asic_reset() force completes all HW fences before
>> the engines are stopped. Engines which were not hung keep executing
>> until the ASIC reset (bare metal) or until the FLR done by the host (SR-IOV).
>> This has two consequences:
>>
>> - the fences are signaled while the engines can still access the memory of
>>     those jobs, so it can be freed or reused while the GPU still uses it.
>> - the still running engines write an older seq over the force completed
>>     one. After the reset the first submission emits a pipeline sync waiting
>>     for sync_seq, which never arrives, the IB test times out and the reset
>>     fails.
>>
>> The second one is seen on an SR-IOV VF where a compute ring hangs
>> while a gfx workload is running: the IB test after the VF FLR fails
>> with -ETIMEDOUT, accel_working stays false and the reset only succeeds
>> on the retry.
>>
>> [how]
>> Move the force completion into amdgpu_device_force_complete_fences()
>> and call it only once the engines are stopped and before anything is
>> reinitialized:
>>
>> - bare metal, reset handler: in amdgpu_reset_perform_reset() between
>>     perform_reset and restore_hwcontext, since prepare_hwcontext doesn't
>>     stop all engines.
>> - bare metal, default method: in amdgpu_do_asic_reset() after the ASIC
>>     reset and before amdgpu_device_reinit_after_reset().
>> - SR-IOV: in amdgpu_device_reset_sriov(), right after the FLR.
>>
>> Stopping the engines clears sched.ready of some rings (KIQ, MES, VPE),
>> so the rings are selected by fence_drv.initialized like
>> amdgpu_fence_driver_hw_fini() does. That single loop over adev->rings
>> also covers the MES and KIQ rings, so their separate loops are dropped.
>>
>> The UVD fence is in VRAM, which can't be accessed after a full ASIC
>> reset until the ASIC is posted again. Skip it after a full reset in
>> amdgpu_do_asic_reset(), amdgpu_uvd_resume() force completes it during
>> the resume.
>>
>> amdgpu_dpm_compute_clocks() waits for the fences of all rings. It's
>> called from the display and SI UVD/VCE suspend, which now runs before
>> the fences are force completed, so skip that wait during a reset. It
>> never waited for anything during a reset before, since all fences were already signaled.
>>
>> If the reset gives up (SR-IOV RMA, no FLR after the retries, or a
>> failed bare metal reset) the fences are still force completed so that
>> the waiters are released.
>>
>> v2: on bare metal force complete after the actual ASIC reset instead of
>>       at the end of amdgpu_device_pre_asic_reset(). The mode2
>>       prepare_hwcontext handlers don't stop all engines and a failed
>>       amdgpu_device_ip_suspend() leaves them running.
>> v3: don't touch the UVD fence in VRAM before the ASIC is posted again,
>>       don't wait for the fences in amdgpu_dpm_compute_clocks() during a
>>       reset.
>>
>> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
>> ---
>> Testing:
>> - SR-IOV VF: compute queue hang while gfx workload is running. Without the
>>     patch the IB test after the VF FLR fails with -ETIMEDOUT and the reset
>>     only succeeds on the retry. With the patch the first reset succeeds
>>     and FurMark can be started again.
>> - Bare metal: mode2 reset (amdgpu.reset_method=3) triggered through
>>     amdgpu_gpu_recover in debugfs while FurMark is running. Without the
>>     patch the IB test after the reset fails, with the patch the reset
>>     succeeds.
>> - The v3 changes only affect ASICs with UVD or with legacy DPM/powerplay,
>>     they are not tested.
>>
>> XGMI (Sashiko): when a hive node fails the ASIC reset, the flush loop
>> in
>> amdgpu_do_asic_reset() stops at that node and the fences of the other
>> nodes are force completed while their reset work may still run. That's
>> the "reset gave up" case, before this patch the fences were signaled
>> even earlier, before anything was stopped. Flushing all reset works
>> there isn't safe either: with BACO a node failing
>> amdgpu_device_baco_enter() never reaches task_barrier_exit(), so the other workers never finish.
>>
>> UVD on SR-IOV (Sashiko): the UVD fence is still force completed right
>> after the FLR in amdgpu_device_reset_sriov(). The VF reinit calls
>> hw_init and not resume for UVD, so amdgpu_uvd_resume() doesn't run and
>> skipping it there would leave the UVD fences unsignaled. The memory
>> controller of a VF is owned by the host, which has already
>> reinitialized it when the FLR completes, so VRAM should be accessible
>> at that point. I haven't verified that, UVD with SR-IOV only exists on Vega10 VFs.
>>
> 
> Given that processes are not expected to continue or use stale buffers after the device reset, why not just resync the seq value (ex: with
> amdgpu_fence_write) after a reset?
> 
> Thanks,
> Lijo
> 
> 
>>    drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
>>    drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 118 ++++++++++++---------
>>    drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
>>    drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |  15 ++-
>>    4 files changed, 93 insertions(+), 54 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>> b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>> index 455505cf7762..3bc5df440b64 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>> @@ -1044,6 +1044,10 @@ void amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
>>    int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>>                                 struct amdgpu_reset_context *reset_context);
>>
>> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
>> +                                      struct amdgpu_reset_context *reset_context,
>> +                                      bool skip_vram_fences);
>> +
>>    int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>>                         struct amdgpu_reset_context *reset_context);
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> index 20245502ccfa..413f00add950 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> @@ -4971,6 +4971,53 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
>>        return 0;
>>    }
>>
>> +/**
>> + * amdgpu_device_force_complete_fences - force complete all HW fences
>> +for a reset
>> + *
>> + * @adev: amdgpu_device pointer
>> + * @reset_context: amdgpu reset context pointer
>> + * @skip_vram_fences: skip the rings with the fence in VRAM (UVD)
>> + *
>> + * Must only be called once the engines are stopped. Signaling a
>> +fence while
>> + * the engine is still executing lets the memory it uses be freed or
>> +reused,
>> + * and the engine can still write an older seq over the force completed one.
>> + *
>> + * Stopping the engines clears sched.ready of some rings (KIQ, MES,
>> +VPE...), so
>> + * select them by fence driver like amdgpu_fence_driver_hw_fini()
>> +does. This
>> + * also covers the MES and KIQ rings, which have no drm scheduler but
>> +use the
>> + * fence for polling.
>> + *
>> + * After a full ASIC reset VRAM can't be accessed before the ASIC is
>> +posted
>> + * again, so @skip_vram_fences must be set there. amdgpu_uvd_resume()
>> +then
>> + * force completes the UVD fence once VRAM is accessible.
>> + */
>> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
>> +                                      struct amdgpu_reset_context *reset_context,
>> +                                      bool skip_vram_fences)
>> +{
>> +     struct dma_fence *fence = NULL;
>> +     int i;
>> +
>> +     if (reset_context->reset_req_dev == adev && reset_context->job)
>> +             fence = &reset_context->job->hw_fence->base;
>> +
>> +     amdgpu_fence_driver_isr_toggle(adev, true);
>> +
>> +     for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
>> +             struct amdgpu_ring *ring = adev->rings[i];
>> +
>> +             if (!ring || !ring->fence_drv.initialized)
>> +                     continue;
>> +
>> +             if (skip_vram_fences && ring->funcs->type == AMDGPU_RING_TYPE_UVD)
>> +                     continue;
>> +
>> +             amdgpu_fence_driver_force_completion(ring, fence);
>> +     }
>> +
>> +     amdgpu_fence_driver_isr_toggle(adev, false); }
>> +
>>    /**
>>     * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
>>     *
>> @@ -4998,6 +5045,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_device *adev,
>>        if (r)
>>                return r;
>>
>> +     /* the VF engines only stop with the FLR done by the host */
>> +     amdgpu_device_force_complete_fences(adev, reset_context, false);
>> +
>>        amdgpu_ras_clear_err_state(adev);
>>        amdgpu_irq_gpu_reset_resume_helper(adev);
>>
>> @@ -5254,62 +5304,14 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
>>    int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>>                                 struct amdgpu_reset_context *reset_context)
>>    {
>> -     struct amdgpu_job *job = NULL;
>> -     struct dma_fence *fence = NULL;
>>        struct amdgpu_device *tmp_adev = reset_context->reset_req_dev;
>>        bool need_full_reset =
>>                test_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
>>        int i, r;
>>
>> -     if (reset_context->reset_req_dev == adev)
>> -             job = reset_context->job;
>> -
>>        if (amdgpu_sriov_vf(adev))
>>                amdgpu_virt_pre_reset(adev);
>>
>> -     amdgpu_fence_driver_isr_toggle(adev, true);
>> -
>> -     if (job)
>> -             fence = &job->hw_fence->base;
>> -
>> -     /* block all schedulers and reset given job's ring */
>> -     for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
>> -             struct amdgpu_ring *ring = adev->rings[i];
>> -
>> -             if (!amdgpu_ring_sched_ready(ring))
>> -                     continue;
>> -
>> -             /* after all hw jobs are reset, hw fence is meaningless, so force_completion */
>> -             amdgpu_fence_driver_force_completion(ring, fence);
>> -     }
>> -
>> -     /*
>> -      * MES scheduler rings have no drm scheduler, so they are missed by the
>> -      * loop above. Realign their polling fence too (one per XCC), otherwise the
>> -      * first post-reset submission polls forever on a stale seq. sched.ready is
>> -      * only set while the driver owns the ring.
>> -      */
>> -     for (i = 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
>> -             struct amdgpu_ring *mes_ring = &adev->mes.ring[i];
>> -
>> -             if (mes_ring->fence_drv.initialized && mes_ring->sched.ready)
>> -                     amdgpu_fence_driver_force_completion(mes_ring, fence);
>> -     }
>> -
>> -     /*
>> -      * KIQ rings are polling-fence/no_scheduler like MES, so realign their
>> -      * fence too (one ring per XCC), otherwise the first post-reset KIQ
>> -      * submission polls forever on a stale seq.
>> -      */
>> -     for (i = 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
>> -             struct amdgpu_ring *kiq_ring = &adev->gfx.kiq[i].ring;
>> -
>> -             if (kiq_ring->fence_drv.initialized && kiq_ring->sched.ready)
>> -                     amdgpu_fence_driver_force_completion(kiq_ring, fence);
>> -     }
>> -
>> -     amdgpu_fence_driver_isr_toggle(adev, false);
>> -
>>        r = amdgpu_reset_prepare_hwcontext(adev, reset_context);
>>        /* If reset handler not implemented, continue; otherwise return */
>>        if (r == -EOPNOTSUPP)
>> @@ -5547,6 +5549,10 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>>                }
>>        }
>>
>> +     list_for_each_entry(tmp_adev, device_list_handle, reset_list)
>> +             amdgpu_device_force_complete_fences(tmp_adev, reset_context,
>> +                                                 need_full_reset);
>> +
>>        if (!r && amdgpu_ras_intr_triggered()) {
>>                list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
>>                        amdgpu_ras_reset_error_count(tmp_adev,
>> @@ -5820,8 +5826,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
>>        if (amdgpu_sriov_vf(adev)) {
>>
>>                /* Bail out of reset early */
>> -             if (amdgpu_ras_is_rma(adev))
>> +             if (amdgpu_ras_is_rma(adev)) {
>> +                     amdgpu_device_force_complete_fences(adev, reset_context, false);
>>                        return -ENODEV;
>> +             }
>>
>>                if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
>>                        dev_dbg(adev->dev, "Detected RAS error, wait for FLR
>> completion\n"); @@ -5834,12 +5842,22 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
>>                        amdgpu_virt_release_full_gpu(adev, true);
>>                        goto retry;
>>                }
>> -             if (r)
>> +             if (r) {
>> +                     /* the FLR may have never happened, still release the waiters */
>> +                     amdgpu_device_force_complete_fences(adev, reset_context, false);
>>                        adev->asic_reset_res = r;
>> +             }
>>        } else {
>>                r = amdgpu_do_asic_reset(device_list, reset_context);
>>                if (r && r == -EAGAIN)
>>                        goto retry;
>> +             if (r) {
>> +                     /* the ASIC may have never been reset, still release the waiters */
>> +                     list_for_each_entry(tmp_adev, device_list, reset_list)
>> +                             amdgpu_device_force_complete_fences(tmp_adev,
>> +                                                                 reset_context,
>> +                                                                 false);
>> +             }
>>        }
>>
>>        list_for_each_entry(tmp_adev, device_list, reset_list) { diff --git
>> a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>> index 8b8cd8f905e1..85960b49abc1 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>> @@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
>>    {
>>        int ret;
>>        struct amdgpu_reset_handler *reset_handler = NULL;
>> +     struct amdgpu_device *tmp_adev;
>>
>>        if (adev->reset_cntl)
>>                reset_handler = adev->reset_cntl->get_reset_handler(
>> @@ -270,6 +271,15 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
>>        if (ret)
>>                return ret;
>>
>> +     /* prepare_hwcontext doesn't stop all engines, only the reset does */
>> +     if (reset_context->method != AMD_RESET_METHOD_ON_INIT &&
>> +         reset_context->reset_device_list) {
>> +             list_for_each_entry(tmp_adev, reset_context->reset_device_list,
>> +                                 reset_list)
>> +                     amdgpu_device_force_complete_fences(tmp_adev, reset_context,
>> +                                                         false);
>> +     }
>> +
>>        return reset_handler->restore_hwcontext(adev->reset_cntl,
>>                                                reset_context);
>>    }
>> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>> b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>> index 50ab2b690e7d..a563f88566bf 100644
>> --- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>> +++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>> @@ -589,10 +589,17 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
>>        if (adev->mode_info.num_crtc)
>>                amdgpu_display_bandwidth_update(adev);
>>
>> -     for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
>> -             struct amdgpu_ring *ring = adev->rings[i];
>> -             if (ring && ring->sched.ready)
>> -                     amdgpu_fence_wait_empty(ring);
>> +     /*
>> +      * During a reset the fences of a hung ring are only force completed
>> +      * after the ASIC reset, waiting for them here would never return.
>> +      */
>> +     if (!amdgpu_in_reset(adev)) {
>> +             for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
>> +                     struct amdgpu_ring *ring = adev->rings[i];
>> +
>> +                     if (ring && ring->sched.ready)
>> +                             amdgpu_fence_wait_empty(ring);
>> +             }
>>        }
>>
>>        mutex_lock(&adev->pm.mutex);
> 

