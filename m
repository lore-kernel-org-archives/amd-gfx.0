Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A52606A32E
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 03:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fs9E6drr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3376710E0D0;
	Tue,  1 Dec 2026 03:23:09 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013013.outbound.protection.outlook.com
 [40.93.201.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F85110E0D0
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 03:23:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EZqWkYTtAzvm40RcxNpg40f+T4WVR2Nju1RLVz+yhp1r/BFwXS26pA8fxLhoQBcrNDvL0xqMDBQzBp09abCNlFW8ynTYkfNAPxImckyggmvGoTxBHHHyzAvtA0oP450CWFP+NwkZ0FIFL3kQ89OeaY+bcneYz9Oil6XYql8aB28cxWnhVj7Vdk6NFbbkuxRJL1sF3O8oUlBD8LsJfHCTxxZMQWaTp4LaDly3VRgBqm6nNjCQoh3u9OJ+gAJnwcqUzHhnbNR6RIbs4w22Arvu+0934JRIbV1KcQpK33uFiJHP846jzqVJRhvHN5TvrQazJV2nHC5HOSkDttx2VvMqzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NWFNihhxB+m198eEJ+4mAK7loE7JjeTpVgirrkBIT8Q=;
 b=djIJvPlkGQj9DqnBWnnHU0nXemnPPV7v/m4MaQKu8UU5Ven4C4oqbMmikvU/Sr3ly4faRB0FyMMjoDEbLJywpE9wRdnrla0bG5ePIwcPaA/DnW0aJWSHcw8M4coVuN/w0Raet39XL2+Mo9dQ3Ocd/h5x5i8YSj51i8FP/hb3G2HZHZqTY7Bp5B5KYu9ZCuu85ypdGKNoTeu1q8d+TP8no/PbuuqzwwW0J01NCI++T3go/co+adUsGeG6yzMgtwirEe9TkX2zqe5hfJcjoOkGaHNsvaK/g2d6pOi/TNGIzLNjBjARbL4Yn02082VDeHTsoiOp/yBDtu7zWsMLDz6Unw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NWFNihhxB+m198eEJ+4mAK7loE7JjeTpVgirrkBIT8Q=;
 b=fs9E6drrgNaORIbBCxdYYLqPmlMLInKMB43GeCugSxq0M3TxIINJWFat8XU2Tc+fpY1dM9oi4xrpyHm71KCtzYVp7PNNryp4u54ysmbYJVMbsvAATBIwIP4Z1TODvXo+e/YVCvPGXzg+22xN9X6fL7vq5FITRgIKH05PJU4kltw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by SA1PR12MB8888.namprd12.prod.outlook.com (2603:10b6:806:38a::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 03:23:00 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 03:23:00 +0000
Message-ID: <a3d5651d-e516-4632-af07-8ae7a6a4a81a@amd.com>
Date: Tue, 1 Dec 2026 08:52:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
To: Mukul Joshi <mukul.joshi@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Felix.Kuehling@amd.com, Harish.Kasiviswanathan@amd.com,
 philip.yang@amd.com, Sashiko-bot <sashiko-bot@kernel.org>
References: <20261130204733.533769-1-mukul.joshi@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <20261130204733.533769-1-mukul.joshi@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0049.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d3::12) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|SA1PR12MB8888:EE_
X-MS-Office365-Filtering-Correlation-Id: 63adb895-00fb-4830-2b0e-08df4f5a66d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|261026140227099003|10067099003|56012099006|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261021123027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: HF2mkuXCmfC0cDFWFhUCegY5tkXoaUNq3Ec7Zsn1CZkhHgizUJmGlc6tT3PjtCc7/TRrE+ebjMOStmwOyYQxxBiqcS+Hj71nuG6+h8kXd88JAUT1pcmf3BfKDy6zbNseNfHyCVf12V1dy+Vj940ma0ah4f20zpzGt/hTH/bYxVFdc2ImKTpX2g+VP8FWfCFHEKN2D0U/++Zfiy0e58aKu5MTZpwApvZk6pTH8EGBNb/dKWO9gInctd6A6By9ebDovRA8IUoq1jbrlIFFjRZDxrcQ4131yjZQizsPWzrFsxRkbxTFd+FmVvQsP6SXDZiCn0Q8mppLI9baks/c/gd7K9tbZLDgJKuQhOqwBmzneqwLxu5Eqv9YtW2Y9GYps5eqTzV6Z3HakOxs8EvFcOx9Lf47Ek155eb8btyJpEN6D7EGtj2N67fEvV36BiuCkkb9HvMdml15l+LB7R3gAKt5lPTNEqtJmCDGJzR8FjtSD9tm0VZ+lblrV+QHNJ4KI7Y1IxmTPQc8BIEAHtxzWBZrkupeJyK5rnwxqTaeBUQbJ08OBj05sK6CxD72arBk5BLlS0Cnw4h6UekEXTHPpMWqENRXvO1o9F4Phd1dI/7Si7mRo+E7EZMLgpooDpe64iG54AkpjAqBaniT0AtRsu2deu+otCnGVe3nN4XVmYCm1ww=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VzFaYjFnVUYzQ2txM1RSZE5QMTRZblFDZ3JqVVV5M2I0UXdGVng1ZG5SeW9i?=
 =?utf-8?B?ajNSdGk1aWhZQnlEak1NWjdmWTgzUjdkWXJ3S2F6Z2l5U3JLUnBjUlVlakln?=
 =?utf-8?B?MENXQXVlcm1rSE9INFp5dXN0WFVzNC8rdkVLU2Z2QmI4NGh0bThzQ0l3WVgy?=
 =?utf-8?B?WFNoSmk2SlBKZFJ3STcxRFR1Rk1FcEhEcnJ4VXZPd2lhZG8zSzdTZHkwYktu?=
 =?utf-8?B?R3pNSjJOSjJXSFphbnliQjZsQzBqLy9jeFNwTVNZTElKWC9PWlB1RHNqNHdE?=
 =?utf-8?B?cFJTa1NuaFhFRDFyT3lqaFlOd3FRL2FFcXBKUHhRMkZYcFR2ejR5blI2ZTBs?=
 =?utf-8?B?bVltb1ZnUlVJalh0VGM3VmpvOUNHdU5OTE5vWXVVV01SSkxYMFFIdkFIZEVY?=
 =?utf-8?B?ZkNDdFB5bDhBaDFLZ1YyeXQ1ZHI5RFYwUEtOVEVsQjY3L0hPUHNjZ0Fjc0Zx?=
 =?utf-8?B?N2VZUld1TjJNaFZWRWlMeVNLNnpvVk0vNHhQQlVsblZuZThUV3hwNXZqamRO?=
 =?utf-8?B?K2dmY1pvcVRKcTBjS3dHWVdqaWxJSTR2eTc5T2pZTUJPckJUc092K3E1a0kr?=
 =?utf-8?B?Q3N3UmdzTElld2YxelpVZmlkejFIbnJ2Rnppb3Bvb003NGM3SFJoZVFwZ3BL?=
 =?utf-8?B?V1VyQVpuZDRZaE9ZY2dsSUxmdldweW5ScmFxWjl3dTgrYW9rM1k0QlZmWE51?=
 =?utf-8?B?Ti9zKy9LWDY5R2NqTTkzNFArV01LRTR4V1E3blBLczdFSGE2NEFyT0RZNU1l?=
 =?utf-8?B?MnNRNXJGdW95OW9DdWpBZjVXQmJqU1JPSDlJS1ZXSjl5MnRqTDN3Z3VUbXdt?=
 =?utf-8?B?STc5ZnRoYnVyYmN2YjhDZGhicmlDTTJlclo0M1Nwd3doUWxNVVAxdzBTSS9S?=
 =?utf-8?B?K2szbVBEZTI0VWl5UGJwNmNhaUNHNXN0eGlMc0t6elVVRUFkd1NBM2NPMUUy?=
 =?utf-8?B?NUpBa0pSQUVKM1YrcUx1ZUNiSEErS1htSy9XWHdVMjRJbGZvRWJ2bWhuREc3?=
 =?utf-8?B?a2lxVm0zeGNLRFF2NGhPdW1WT1JIbnIxdVRHUzhHRUlDTmtGM3RJb1RjUnlR?=
 =?utf-8?B?RlZuN2ZhL0paaDMraDV1N2FOcUhyRDM2VDhaUXd5Q21IRlZXUUptRUlEQXRv?=
 =?utf-8?B?QWlxVk9NNkxiRDZRWFhocGJpRG9Eakg0a01pWFl4UjBXRXR3ZEh4KzF4cW5u?=
 =?utf-8?B?WEM3UjRYNjl4cGhUSnB3eXNTWGN4d3FZbHBUU1kvQjFqcnh3TThyY2I5SHpp?=
 =?utf-8?B?YjlmK1dOOS9SSEZ5OVQvY0N6RnJnYzA2c2VVZTFuR05UTFhnb2lPRFFCRUxt?=
 =?utf-8?B?MlNVcjVjakJhZWphZkxSeGFYOS91QmkrWnorRTVONFdkcWY5VzBMdStBUVdm?=
 =?utf-8?B?U1NlOTAwOTZHa0hHVUp5WVYxTFVIaTVjenpTYkREa1BNUTBRelBsN3FVSUVK?=
 =?utf-8?B?cnFLNGlBSENncGVMVE1YRWxheGZuVk1QVHM5N09EVGdhNlgzK3FGRzU5c1g4?=
 =?utf-8?B?RTIzTmNNL3Zud3pzNzZqcUhoYWlXcE5MaGNYMFFBRVQ1eG8vY1d2bVhDUHNw?=
 =?utf-8?B?OWtoVTd3ZjhQbDY3WE94ZGJ2MWJxNEdMRzZ1cFpCRGNTNXdQenpza0ZIMktn?=
 =?utf-8?B?K0VqTy9jSTdJV0ZKME95dkNONXpTOVpEQ2ZlaU0yWlVXSmcwNG8yb041R3Z5?=
 =?utf-8?B?em9hUC9meG1KU3MrYnBaY1B3ZUZzTGNBa0ZlNVVkK2RFL25IbUNjZWNjdkRX?=
 =?utf-8?B?UkhIcS9oREFUM0x6RDI5UTlIU2N0KzlueW55SFF1Rm9BWHdGcW5jRWx4by9P?=
 =?utf-8?B?K3oxRmRxR25xTnUvQkFkaGVMdnhZZ0RFRlI3MUpmM2ZjZEh2QmQrTk1TTDds?=
 =?utf-8?B?NjJrOTdwa2I0MDNKOVlhRk5obWY1alhKWThzaVJiV1NuaG9VUkhOQ1E1ajlF?=
 =?utf-8?B?ckYvZkhza2sxenQzeWZiNzRzbCtsbEdSMzFhUTJjMTU2YkVsNVd4dkFVanM3?=
 =?utf-8?B?aklsOHMvSWhXT1N5ZWV1UnVnRW5kc3R2MGE0WC9HQkF4Q1Y4SGY1WU4rUU9a?=
 =?utf-8?B?aHFyNk9pcXVDSHVXUTM0VVlxaDN0cDZyaDhiRVdZVVY4SjJqemFyRHlOYVV2?=
 =?utf-8?B?MXlnTng4QzVrYzA5SmZpTHdoMVVSbC9lL3VLRzB5cGpsc1hwcjJsYnBxUE54?=
 =?utf-8?B?azlHSHlPVFJmM3pDSXF6b0pWdHJUbHRvTnQxV1hOa2FsM3o4OE1EUExLZ3Jz?=
 =?utf-8?B?QTVHTW1MMHJuUkNOZnowbmMwNmw1ZTQwT2c0REkzOVBXdDRYV2lQOTJXVGk0?=
 =?utf-8?Q?4YQEECvKf2u7aVMnDT?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63adb895-00fb-4830-2b0e-08df4f5a66d5
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:23:00.2502 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q+e3eYlPUdLvKLl6kf6MwGZPBSrK52eDO+zUjfxVIDCVAHJuTSXl4aa0uLduWW1g
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8888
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 01-Dec-26 2:13 AM, Mukul Joshi wrote:
> AMDGPU_UALINK_ACCEL_STATE_ERROR sorts above every configured state, so
> a local peer in the error state passes both the "pPod configured" and
> "vPod configured" checks in __check_local_vpod_integrity() and is
> treated as a healthy vPod member. The local vPod is then activated
> around an accelerator that cannot participate.
> 
> The error state is also entered when __check_ppod_info() fails on a
> configuration that already includes vPod information. Such a peer
> never reaches PPOD_CONFIGURED, and its accel_id is unvalidated
> firmware data that is used to index vpod.active_accel_bits without a
> bounds check.
> 
> Check for the error state first, before any other state check. Fail
> the integrity check if the errored peer is a member of this vPod, and
> skip it otherwise. If its accel_id is out of range, its membership
> cannot be determined, so treat it as a member and fail the check
> rather than risk activating the vPod without it.
> 
> Fixes: 448a35158bee ("drm/amdgpu: Assign accel state based on ASP config")
> Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
> Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
> ---
> v1->v2:
> - Ensure invalid accel_id peer fail VPOD activation.
> 
> v2->v3:
> - Check error state before PPOD_CONFIGURED check.
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 19 ++++++++++++++++---
>   1 file changed, 16 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index 0982d8455b0c..6d675c318952 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -1169,17 +1169,30 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
>   			continue;
>   
>   		peer_info = peer_adev->ualink.info;
> +		accel_id = peer_info->ppod.accel_id;
> +		/* An errored peer's accel_id may have failed validation, in
> +		 * which case its vPod membership is unknown: treat it as a
> +		 * member.
> +		 */
> +		if (peer_info->accel_state == AMDGPU_UALINK_ACCEL_STATE_ERROR) {

I don't think anything can be inferred from an accel id in error state. 
It could be part of a different vpod altogether. It's better to just 
skip it.

Thanks,
Lijo

> +			if (accel_id >= AMDGPU_UALINK_ACCEL_MAX ||
> +			    test_bit(accel_id, info->vpod.active_accel_bits)) {
> +				dev_warn(adev->dev,
> +					 "UALINK: integrity fail: errored peer accel_id=%u is or may be a vpod member\n",
> +					 accel_id);
> +				return -EINVAL;
> +			}
> +			continue;
> +		}
>   		/* peer device ppod not configured */
>   		if (peer_info->accel_state <
>   		    AMDGPU_UALINK_ACCEL_STATE_PPOD_CONFIGURED) {
>   			dev_info(adev->dev,
>   				 "UALINK: integrity EAGAIN: peer accel_id=%u not ppod-configured (accel_state=%d)\n",
> -				 peer_info->ppod.accel_id,
> -				 peer_info->accel_state);
> +				 accel_id, peer_info->accel_state);
>   			return -EAGAIN;
>   		}
>   
> -		accel_id = peer_info->ppod.accel_id;
>   		if (!test_bit(accel_id, info->vpod.active_accel_bits))
>   			continue;
>   		/* peer device vpod not configured */

