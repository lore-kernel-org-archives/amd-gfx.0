Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C627606A326
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 08:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FrfcsxYt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F04AB10E00C;
	Mon,  7 Dec 2026 08:59:09 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013044.outbound.protection.outlook.com
 [40.107.201.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3A1A10E00C
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 08:59:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xq+gsS/PurOwFPZ0m8QdfNHaBt8LPYNDDpXxq3Pgy+oziw9rlI2vRpYNQ1vK8UZtFhqOrp5h3EnooWglKqc8ZdROR3CPiFmZIBgJI10BAO0bFduVGEJKAC+1HOuzdyfsC2MhqMB1q+ZbF5KnqWTxduFbcqNEFT/CNoKp1nVHGV4Oa47QwpLNAB1Aq1k8I7UjGH4r2xs/JFKdMdaDifOOiNYr9lJfVqnKUVDMZlMn9APc4bgwRD6jqvBTi0wwzhlmeuHCVxF0r2CrrMl5qwYgHH1RqHlyX1TgUqp3XocRrEklPPyXoXn96J2HgvqULiXV/3TjWKHYjRvmOqlSx39CkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O5/qawnq8GM7WkRK2qOEht9KcBWYnS3dlhAuKVtr82E=;
 b=QdRnE+qKL1E+fEkDhmbrHsFNy37fCQ2fq1tTpU0QHJg+IgwM4O7VDJ+iY3J6jNc3MlICwNiOXeVf0Bs9IH3w9JHF4hDozsVzfQz27kySoWHho5gWoE9InlGBr/Gvj/F9LWtJWO54q9YGSQwHykGnbPf4MbgJRo710JebNs6sPmUVVgRSUemNA/ypeHvjk6Q5gh2UqLm6yp2qiW7sKqX0vLZSAo8VR8Blt08YogU07RrqVGjovDZxYagufy7zm58YSvfwbpGxUshOc7RQ8bNzSmMjZxQtfvnqx92h1N/oVFmkToyiG1pGS+mMt7lhdPfLsP1mlbtfsrA5AHYArgGlNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O5/qawnq8GM7WkRK2qOEht9KcBWYnS3dlhAuKVtr82E=;
 b=FrfcsxYtqHyH9dF36wasoyj0OCLtlsrc0uJuBhqJq3DY3Q7rQq8Z6BG3Xz+wAro7a+tWsconNBLt6zrHwVz8gdYSXvN5Hb39ZKGup/5UbCN24D8uFOJ/mlHPb+2+CcDPx4crYzssz8SUzj+SGJvwYibU1Rj+vvcGfcHeFWoiXGk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by MN0PR12MB6343.namprd12.prod.outlook.com (2603:10b6:208:3c0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:59:00 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:59:00 +0000
Message-ID: <e102f2da-c844-4ede-b6e1-77ded4f8c448@amd.com>
Date: Mon, 7 Dec 2026 09:58:54 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: Enable gang submit on SRIOV.
To: "YuanShang Mao (River)" <YuanShang.Mao@amd.com>
Cc: "samuel.pitoiset@gmail.com" <samuel.pitoiset@gmail.com>,
 Mario Sopena-Novales <Mario.Novales@amd.com>,
 "Chang, HaiJun" <HaiJun.Chang@amd.com>,
 "Yin, ZhenGuo (Chris)" <ZhenGuo.Yin@amd.com>,
 "Zha, YiFan(Even)" <Yifan.Zha@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "Deucher, Alexander" <Alexander.Deucher@amd.com>,
 "Zhang, Hawking" <Hawking.Zhang@amd.com>,
 "Zhang, Tiantian (Celine)" <Tiantian.Zhang@amd.com>,
 "Lu, Rio" <ruihao.lu@amd.com>
References: <20250827043425.1944682-1-Yifan.Zha@amd.com>
 <985d89af-9e78-402b-8604-32b340c876af@amd.com>
 <PH0PR12MB5420341B21108D53D9466566E0572@PH0PR12MB5420.namprd12.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <PH0PR12MB5420341B21108D53D9466566E0572@PH0PR12MB5420.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0008.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1d::14) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|MN0PR12MB6343:EE_
X-MS-Office365-Filtering-Correlation-Id: da783fb8-5319-484f-d765-08df54405530
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261022075727099003|261022105027099003|261022115727099003|261022113327099003|261026140227099003|261028144727099003|261026130827099003|261026135527099003|261026121527099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: qBpOgc/v4vYnOFQLZUOVpqbt40dICKlhBV+Rlfgv05syEDHk8lbDQD9bvrrHO7dvndunTHe4xRCwnYR1XKCs7t2FjMJ8kEozbnECo68ywwp8/PXSDFeGD2mI605Dec8JsboQiCPRfBpZZgMsE/m0fimei4Toq7mg2/7QKRFFnVUPwk5fmHPWhDdm4JJ1ym+sA/Is3t+HgJglmhgNFgoKcSps87xJ8ZT3ylcVycp++9qVoSuW44vf6Hf+7RjSB8Co3FoKLUibLv7GXY9/Phv6PaAjb1t8phCVssUSc1M+5MPo8+oDmeTBw6Vydsv/I7v8oDuZJ+u1t0Gl2SV2XZnapUczuX9tpECZWDl2rHRQmo9fEp6nTEMWHalP5uBN/g7UamBSSEgni8zq+PVlnC6snElSwKWLYa9LTZ+U60QSVvVuDYM3RbO/TfeGuK1NWE5AskE6Q+IcDa8Cj+hm8jij9UDy5QFieXcN5m4NPMMHr1jAU1Z1JhSXQ0Qy4U0b8EReuNyOtScENqwZn0iwYfjcV/dyVJXRgSRrxXPwWDunRc5U2XNua2h+M3Y5P2KXGpyebksY01RHptPhTG5YIK729L7IO4O05ao7KGxdvJd5EhMfTlfo5714JJmyF+tCwlHa
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(261026140227099003)(261028144727099003)(261026130827099003)(261026135527099003)(261026121527099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MjdDTUVYZnpydStqRGxkdk9kaDRYL2tEdlJwdEFYOXJpTGlRc0NvZzJEb0Zp?=
 =?utf-8?B?WTNML3ZEeEp3aU9iL25WS2lvamRSNmhrSC9YTDA4SzVIOFhZT0dWNEhmRzJS?=
 =?utf-8?B?QTk1dXF6WFZHOGt1NGpvZjFrVlVrYkFZQ0VsZzBxdERDc2p3Q0lHUS9NRXVW?=
 =?utf-8?B?R1owQ0VHMDdMcDJzQWFsM1JIYVFwTFg0U0sxLzFVa1c1WmV3eURLcDZkblhL?=
 =?utf-8?B?SGZjY29ZOEFqS1lyVlBLUVRPTGNwWmZVTUpJWVRnZmxaQ3ppcWRsdGlGRTdi?=
 =?utf-8?B?blZrMkgyS0pPTURiMUMvVFpLMnVkbnZIRm5wUk1UZi9EK2Vnd0dUY3ZYVnNN?=
 =?utf-8?B?Y3VyemFCOFR0aFM5OHROYXEwU1BPdXArTHBnYktrRFk5bmR3clhiZFdTSzds?=
 =?utf-8?B?c3NoaTAreTc0K1Z0b2h5N2srbnFDN2dVQ3YvZXVTQnRuQ3ZRYnFYNTRyd1pu?=
 =?utf-8?B?cllLenJlZ1QwWXQ1R0l5bWZ5QjkwWUZPRDVVV3l2bm9MdDluOVNiVC84ME5C?=
 =?utf-8?B?c3FhR055em1UNnYzK3oyVEZPTVBkT2xGRk04ZkJrN2RwQmthVm45SEZGbHVJ?=
 =?utf-8?B?YUdCVHB4S2h3dmFtZjc4eUVKMWh2TmszRDljWFBMTndhb1hkeDdOMHhPMnR1?=
 =?utf-8?B?MVJJcjEwS0ltdXp0QXZZRHExekp6TnBOZndXc1UrdHB5bW5wbzg2RXkzUVJY?=
 =?utf-8?B?Y3pNTGdYTjNBakVnUW5rL1o2NXVMdFhUV09rUS9TUysvTWFyL0JJc3BJS0dr?=
 =?utf-8?B?cHAzcG90UXdtdEVsZFFBSVlJRXFnY29sVnozNmdxY21aWWNZYlA4azZwc21X?=
 =?utf-8?B?eEZreFJvOWRpUmdkdFZiczRNWDFqbEtyS0RYa2VSd1E0MWZSWFk0dDl5dlNH?=
 =?utf-8?B?cjJVTjQ0MDF1dW0veGNMbXFQa1o0RmNPYnJFUnFZNnEwbWF5Z3dweWp0aUti?=
 =?utf-8?B?d0I2di9veVpkR0RJUFhlSFlrRER4RGdpa2tZTm96WGJnUjhsY3lzeU5vKzMw?=
 =?utf-8?B?TSs2ZVBEdDhIbTNZWFN1VFBaNkJqQ1NNenY0Y0Rsc09tWTFCWllZMFVCMjRs?=
 =?utf-8?B?SThQT2NTak1mM3FMNUJRLzlBQktaL3kxaHUrYzZEWTFIUk8zZXN3UFJWZ1RL?=
 =?utf-8?B?dDBuRjY4cHRvejM3VEJWMjlBSXVhOEZnTXFZU2d4eEpEb2VPMXJtaFZacWxl?=
 =?utf-8?B?UERZRnpmU0VJWCtIVzV6ajVybHMrWDRTWFloQS8yYVBLVkdGQjVCNG40L2Y2?=
 =?utf-8?B?a2g2dHhEUlMyN3BqRTZIQW5rTW05WFBEOXBHM2FlaFZiSFlUK0k3NVo4ZHVD?=
 =?utf-8?B?ZmplcHIxdUJSMnEyVU8zc2hRUlp3ZDR4djZtbkRXMDBvRVo0RENIT3B3S3Y3?=
 =?utf-8?B?V2VRVGdwS2Y3VWxkbkwrbm9aQ0poaXVrRFp3RTlVS1ZkQVd6UnR6dklvYTFB?=
 =?utf-8?B?ZFhPRnB1TjV6VDZKZDV1a1RsakVsOGpNbDluY29VRnE3TE5WSlUrb1pqTDdK?=
 =?utf-8?B?ZXZQbHkvY1JwTUEyWkt5THpSd1VrcUxza05zaTRzZEl0NnpuSzNLTHJCeTl3?=
 =?utf-8?B?QzVyOSt1ZDA0Z3dWYjVNaitRWU1USmVsWkwyQmhzc2hDTEhXSHNnenIzQVln?=
 =?utf-8?B?Y0Yra3FPU01aMUo4OTNzY292N0h5SEI5YXB1bVBKSmlkQUdQdWpWS3ZDTFZR?=
 =?utf-8?B?UU1oSTJQMjVHUUNEN3V2M2gzaTVjclVoRkZnUXR6S3NZQmdzTGdzOE9jRC9s?=
 =?utf-8?B?bWppRm1oODcrOXdEZmFiTXdqVkFsMmp3ZGI2RUVsb1RiVE9CdjljUFJJSUgy?=
 =?utf-8?B?cWN6L1B1VVRURWdOVXV2a1RFM25OVFBCTThKcDdjWUxVZlNaVVBrY2ZCb1pQ?=
 =?utf-8?B?ODlDdVhXbDRHZ1ArandTYWxlWXp0ZlJoTzl3c0FMTjhDME95WGRYYTRzbEVs?=
 =?utf-8?B?ZGF0Z21nalVuRGk1cHRBeDhFcW5vdDZCV09jZGowZVp3bGdpd3MzYTFoQU11?=
 =?utf-8?B?VGV1OVF1Ti9UWlU3Z21KczIxTXJrc2hSOUhrS2tzQnRISjdIMklyVFpFOXlQ?=
 =?utf-8?B?dUhhNW1WbHpLOXUzc010N0IveEhPUVlBQzg5VEJlRGNQeTl4QUZpQjVuOSs0?=
 =?utf-8?B?VWl0THhNNjhPWGZxMGpiQ1pQTzM1U0sxQ0ZJeFg4NHphWnFIZW5XL2NWL2U2?=
 =?utf-8?B?ZXFxUWZHUEpvd3UrSnhBSkhROEZlaytoSFo4Zk5xVjBzRnYzaUcxNW5IdTBU?=
 =?utf-8?B?OXpha0grRUd5a21mRVlRU0cwbG9rRkVSWmxlalR6MXB4MFd2aFJDNXJ3MHg1?=
 =?utf-8?Q?NCL/k796ylQFUL455v?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da783fb8-5319-484f-d765-08df54405530
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:58:59.8819 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hAECHn75C/qSf1umryNjKGc6ujXe9ngZjJvJn3hJf0THWmX4uTcOdk+Ri8qgr2mY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6343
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

Yeah again this stuff is rejected.

Regards,
Christian.

On 12/7/26 04:37, YuanShang Mao (River) wrote:
> AMD General
> 
> Hi @Christian König <mailto:christian.koenig@amd.com>
>         I submitted a patch _https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46994_ <https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46994> in mesa and hope it can fix task/mesh hang on VF.
>         I want to know if you have any other concerns in terms of re-enable gang submit on VF.
>        
> Thanks
> River
>  
> -----Original Message-----
> From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Christian König
> Sent: Wednesday, August 27, 2025 5:22 PM
> To: Zha, YiFan(Even) <Yifan.Zha@amd.com>; amd-gfx@lists.freedesktop.org; Deucher, Alexander <Alexander.Deucher@amd.com>; Zhang, Hawking <Hawking.Zhang@amd.com>
> Cc: Chang, HaiJun <HaiJun.Chang@amd.com>; Yin, ZhenGuo (Chris) <ZhenGuo.Yin@amd.com>
> Subject: Re: [PATCH] drm/amdgpu: Disable gfx IB preemption with gang submit
>  
> On 27.08.25 06:34, Yifan Zha wrote:
>> [Why]
>> Gang submit has conflict with IB preemption which will break the 
>> synchronization between enginees.
>> Specifically, MCBP is enabled default under SRIOV.
>> It will causes gang submit use case failure.
>  
> Gang submit is broken by design on SRIOV.
>  
> As long as nobody comes up with an idea to fix this generally I will systematically reject all patches trying to mitigate the situation.
>  
> What we could do is to return an error on gang submit under SRIOV.
>  
>> 
>> [How]
>> Disable gfx IB preemption when it is gang submit.
>> 
>> Signed-off-by: Yifan Zha <Yifan.Zha@amd.com <mailto:Yifan.Zha@amd.com>>
>> ---
>>  drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c | 4 +++-  
>> drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 8 +++++---  
>> drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c  | 4 +++-  
>> drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c  | 3 ++-
>>  4 files changed, 13 insertions(+), 6 deletions(-)
>> 
>> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c 
>> b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
>> index 264183ab24ec..c4506be4d723 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
>> @@ -8653,7 +8653,9 @@ static void gfx_v10_0_ring_emit_ib_gfx(struct 
>> amdgpu_ring *ring,
>>  
>>        control |= ib->length_dw | (vmid << 24);
>>  
>> -     if (ring->adev->gfx.mcbp && (ib->flags & AMDGPU_IB_FLAG_PREEMPT)) {
>> +     if (ring->adev->gfx.mcbp &&
>> +             (ib->flags & AMDGPU_IB_FLAG_PREEMPT) &&
>> +             (job->gang_submit != &job->base.s_fence->scheduled)) {
>  
> That needs to be handled at the higher level.
>  
>>                control |= INDIRECT_BUFFER_PRE_ENB(1);
>>  
>>                if (flags & AMDGPU_IB_PREEMPTED)
>> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c 
>> b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
>> index 456ba758fa94..725b0e4d9bf8 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
>> @@ -2424,7 +2424,7 @@ static int gfx_v11_0_rlc_load_microcode(struct amdgpu_device *adev)
>>                        if (version_minor == 3)
>>                                gfx_v11_0_load_rlcp_rlcv_microcode(adev);
>>                }
>> -             
>> +
>  
> Unrelated white space change.
>  
>>                return 0;
>>        }
>>  
>> @@ -3872,7 +3872,7 @@ static int gfx_v11_0_cp_compute_load_microcode(struct amdgpu_device *adev)
>>        }
>>  
>>        memcpy(fw, fw_data, fw_size);
>> -     
>> +
>  
> Dito.
>  
> Regards,
> Christian.
>  
>>        amdgpu_bo_kunmap(adev->gfx.mec.mec_fw_obj);
>>        amdgpu_bo_unreserve(adev->gfx.mec.mec_fw_obj);
>>  
>> @@ -5855,7 +5855,9 @@ static void gfx_v11_0_ring_emit_ib_gfx(struct 
>> amdgpu_ring *ring,
>>  
>>        control |= ib->length_dw | (vmid << 24);
>>  
>> -     if (ring->adev->gfx.mcbp && (ib->flags & AMDGPU_IB_FLAG_PREEMPT)) {
>> +     if (ring->adev->gfx.mcbp &&
>> +             (ib->flags & AMDGPU_IB_FLAG_PREEMPT) &&
>> +             (job->gang_submit != &job->base.s_fence->scheduled)) {
>>                control |= INDIRECT_BUFFER_PRE_ENB(1);
>>  
>>                if (flags & AMDGPU_IB_PREEMPTED)
>> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c 
>> b/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c
>> index 367449d8061b..843761947b73 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c
>> @@ -6051,7 +6051,9 @@ static void gfx_v8_0_ring_emit_ib_gfx(struct 
>> amdgpu_ring *ring,
>>  
>>        control |= ib->length_dw | (vmid << 24);
>>  
>> -     if (amdgpu_sriov_vf(ring->adev) && (ib->flags & AMDGPU_IB_FLAG_PREEMPT)) {
>> +     if (ring->adev->gfx.mcbp &&
>> +             (ib->flags & AMDGPU_IB_FLAG_PREEMPT) &&
>> +             (job->gang_submit != &job->base.s_fence->scheduled)) {
>>                control |= INDIRECT_BUFFER_PRE_ENB(1);
>>  
>>                if (!(ib->flags & AMDGPU_IB_FLAG_CE) && vmid) diff --git 
>> a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c 
>> b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
>> index a6ff9a137a83..47b10528e07b 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
>> @@ -5420,7 +5420,8 @@ static void gfx_v9_0_ring_emit_ib_gfx(struct 
>> amdgpu_ring *ring,
>>  
>>        control |= ib->length_dw | (vmid << 24);
>>  
>> -     if (ib->flags & AMDGPU_IB_FLAG_PREEMPT) {
>> +     if ((ib->flags & AMDGPU_IB_FLAG_PREEMPT) &&
>> +             (job->gang_submit != &job->base.s_fence->scheduled)) {
>>                control |= INDIRECT_BUFFER_PRE_ENB(1);
>>  
>>                if (flags & AMDGPU_IB_PREEMPTED)
>  

