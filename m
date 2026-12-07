Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE346606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MGTnjG5C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 396D510F4AB;
	Mon,  7 Dec 2026 16:40:03 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013039.outbound.protection.outlook.com
 [40.93.196.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C99F710F4AB
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:39:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wz8GaqeevezrDxyIIbwj39kY7JWLQ7+VHspmkn8Ro5lUmuh+CFdpE8gS0PyCMXdSU7CvOZcqxGjeF1Km9vYCBcLOFwZT2fnZA/J8IvB/dh7el/i4jd7epr/my95QDzGyKFd14saxRRq/hu08ZIyjWmsyzcv5ioqjEL1rCsWY5AtQROQ8SXrNIThGc81xeB495c+pYyS0cLuMj/UJmaBcOEsVHsoRBJtv9RtwLC+6anqA1Nu/JB7LNYzTRXUZ+aPUrUEN0RTCjAXNkQtVpAIt5Tb3Y0P4lOvhhxpobCn5lkLwtVPJTiaeC/ujjmscOX51952ZwpgGDn1iFTgx8fVRbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8WETZ4vbZffy9XcUYFy7HFnjtlB/s4ykVN4Cm8R8b30=;
 b=IPLaiMk7XAGAxA96niwRz5MhSupUWo8LMDJ7bHEDu/NTXH3ntbj10Sk5Cs+1u1eS08EBUX8Ta50hL8x4qjdayr7K+V2fbCjSYxm4El+yBQpNA873MBs4VIYK8zR0uIdGeJyAH852yMH/ZvHoild+1RhzI7fbvN0S8+xzDq8xRr2jLK9CCYROg3cgifDgIfhXuA5Pxp6F0zqqKD52iUUfmmpYoLSzUNjkddBCvTxTP89RXzdwkJIyM1l5h4GyckTa5wpUFKKf2v5zVo2fmE7y+LSB4jihD4dtvmwMgQjQnCujPdg4gObVwgJVcPiohaav8zfw7sSK2AzBnCFC7hfYAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8WETZ4vbZffy9XcUYFy7HFnjtlB/s4ykVN4Cm8R8b30=;
 b=MGTnjG5CW3J2/kVvHQgwoHDxkPgN/IUyyDEZxFm7nR3odlFNeQ+2sW1v7zDmaUK5naUzl7B2LcauBuGmNRRla2dDRdAQ5DCEgeScq050mMNEDh2HBCV34jLO1sb8fQaLduMX9KvWK94o4BptJTFnob71nKr3i21wWz/ePdNIlnk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by DS8PR12MB701141.namprd12.prod.outlook.com (2603:10b6:8:447::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:39:53 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:39:52 +0000
Content-Type: multipart/alternative;
 boundary="------------OJGz29avg5aMu16EeQE3tFfQ"
Message-ID: <cbe7956a-5bc9-4320-bb5d-39b7d5d848b5@amd.com>
Date: Mon, 7 Dec 2026 11:39:51 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv2] drm/amdgpu: reject UALink peers outside the vPod active
 set
To: Mukul Joshi <mukul.joshi@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Felix.Kuehling@amd.com, Harish.Kasiviswanathan@amd.com, philip.yang@amd.com
References: <20261204144157.965052-1-mukul.joshi@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261204144157.965052-1-mukul.joshi@amd.com>
X-ClientProxiedBy: YT2PR01CA0022.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:38::27) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|DS8PR12MB701141:EE_
X-MS-Office365-Filtering-Correlation-Id: 63183349-7232-4869-da83-08df5480b78a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|261009223027099003|261021121427099003|8096899003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261022113327099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: QSHdGvM+kNNpnSz2rzJsI1uNtgBXBW9movNPtO+l2Yqv43mHLB94PtfZlUrboOJko9Zd5MF9xQi8HSXAneDFIX4Tvwl0cNZiKdUfLSCYTRVLVqFvz+beAo/c5zODvyzzJ3rA+jlE9Y4ef2r4i0kKX4/XDOEAc5emSlOSMrQ8YYtgLrZu9Hka6bdTOXjLEh6I4foO6xvYNQUHefAsX5GA7GRx7FErKxuih7sRjANF9r1fx79CYccGJaxxS2DqCdAHbnQ1SsK9QKuvDghBDnrvAyCdN20QL19+IR8cG9KPNCu5ugxYswl4L+tLNOFqgEk8NavFpwXAtes99mVjQhfvuo704V6nrON04brcAV2wGwvtxDwX5is7TMl0xaTQpgVM020aI/UWZfUcQxWS1ELtqZURkSBKgM+ooyi2+7xmVuBwOTTuxh+BOBMP1SjUiPq63HExF1mFcZvj8ebbNuMjTWepwWmCsdOG4Cvv/Uh3D4yexMW1kK79fFmoowsofd300wK2YmSL559Ton35JP7MvVb1nJzMXjl0WtcHcdsEcrRJYNXCznOhjbhVLvgJl/js0wYpb9vaegCGcfebxiin7o024Cl3E4DWHs32OF+p47IPrrlT309VyqaIQImngvNpgmWZqf/2TfeYLzi78hq41efT3Ot7QLO3iAXs+wNWkVQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(8096899003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q0tScHk2VklCZnY2eWhYakY3SWw0WXhiTGdYdFhmTDVXNGJPUHFtcEFTT1VQ?=
 =?utf-8?B?ZTJESEJmVGxBTmhlRjhEcDNIZkplLzh3Qy9jTzFXMVYwNjFLbTczYnFtb0t3?=
 =?utf-8?B?K1p4WEFkSlJLanJac3dmL1VnYlN3NGpTWSt2akt2RFcvOTlKZDUrVkNUUEth?=
 =?utf-8?B?Y1BZSG10ZTA2TUNOUDUzRFlYazRrSWpQU3ZrZDR5dDFWTHI0RTBBYnZjaVRt?=
 =?utf-8?B?Y0syVjZTQS8rZU1XRHBhaGV2OCtJVmxlWFdZeDdrRE5VaGNIcDdXc2wrYTF1?=
 =?utf-8?B?NG5Bcyt5a0FXZEJDM2VINzhFR2c0WTNXVDJtaE5zdzArY1pJNUVGL1lnakNQ?=
 =?utf-8?B?K2o5RHJnbEl1TFZMUUxHSmFUNTl6MEhybVlYL1QzVm4wZzJqUUJqZm53Z1R4?=
 =?utf-8?B?Mk5wWEtuaGNmWkplaWQxU2llR0FBV2dTMmhOQk40UlBmaUpCMkNBUTZmZk1r?=
 =?utf-8?B?WlZFYWpoZnVlK2k5UzFZRVY4dVBhT3pGVXhLaDNnSXJBazN1WUNDSWc4VE1J?=
 =?utf-8?B?OUhwNTM4ckpoenBkYlBIaXVITlAyd2E1czlVUDBFTzhNTnVNWmJDYnNycXBD?=
 =?utf-8?B?d2E3RVJZTGRZbDhzV2JiZHBMcXU4OVFXbFAzSXhIeUlUWTJFbkFlbjRuVzV2?=
 =?utf-8?B?Y2RkMjlpMisxZ0M0cEIzMEllSFp1bXpJNXllVHYwVG1YVytHWlBxUGwzUUVh?=
 =?utf-8?B?S0dxSmptbFRyNlBLV0dUNEIybVFMbDNoWkxvL2ZjMC8vdDRtQmE1eENqamtN?=
 =?utf-8?B?ekNDRGFrTmxFekR0TEpZR3NPRmUxeWRkMENXSG5KRmZWY3M2NEdMZTZoa2Q4?=
 =?utf-8?B?Tzd0Qk9YWVlKdWZrNkNQZXl1WUt0dE12ZTRjRG5KM1JEVU1keUFrV2EybmEr?=
 =?utf-8?B?b2d3V3V6ZFRHUmdpL3pDaWtKR3NOZXVhR2RPRVpuZkZibC92cEx0OUJTTmJW?=
 =?utf-8?B?dXNMaHhCVE9ydEFmdllEV1k5RkViL2lsZkkxZEprWmdWZGdudXc1aDg1ZzM4?=
 =?utf-8?B?U2NZdjFEVkVZNDlGZHJKY3E4c3I0VXppZS9WT1FvZTU3NklIc3RpaUs1bHlm?=
 =?utf-8?B?MWIzRWkwNkJIMHNKWFRDcDkzUCttMTJYM0tpcEl0b3VUeXQrZENCdmVxamFZ?=
 =?utf-8?B?bldtSEI1M0Vma2Z4NUFhYlpnK0x1dmYwd053U044aVNjUnhpZXJFYmM2YjYy?=
 =?utf-8?B?MDV5TFF6Q0hCTHI1dGUvN1hTRVVJYUNGOHB3dWM3aUZaRkZFYmZNS1VGRjE1?=
 =?utf-8?B?Y0lkTkQ5Z0lJeStzQkwvaThlM0pabnh0Qk9JWGlILzNZSFo1U2MzUFV6M010?=
 =?utf-8?B?S1NJMzZXZ01uSXhxanFrV2tjd1ZNUWFIbFRaNm4vaitwUFFkUzlkWmlLOHlB?=
 =?utf-8?B?UTJ6Snh0ZjlpM0FVNDQyU0o3ZVVRRXVmSU5KL3A0SW1ZczBVVHdlREEraERT?=
 =?utf-8?B?Tlh0b2dIN2VPODVFdUl4T203YXNHRFhwYXgydHI2QXNmWUNHZStzRCt2aHFh?=
 =?utf-8?B?ZCtXK1NFczVGTHZxYVlXb081VUdFT2xuNVNJK1VwNE9FQnRGeE1XZmlhOFRw?=
 =?utf-8?B?d214Vy91Z0lCTjJrcVNBaWF2L0ZjdEJabitLU2J3aEJoTUNvdGN6SWs4T2Qy?=
 =?utf-8?B?cW9LNkxGMUpuTGVLT3ZqUmVsUWJnckN5azc2U0ZEZGNFK3RaSnlDUU9XZ05B?=
 =?utf-8?B?NDBrV3B4UWdWemtWdm8rd1Y1Y2NISFhKMmNYdWEvVjhEK3JYUm1ncnA5UTFF?=
 =?utf-8?B?QXVLb2NlSUpYK3pJeWxPd0g3UE85L3NvYkdTbys0bzFMeUxJRHB2V3IwNTRV?=
 =?utf-8?B?a1hjbkE1SzRXUDRjS0JTSWJvbDBNWm5HVWNxckxOMGdOcmU4aFUwZW55NDU2?=
 =?utf-8?B?VlI0QXhSREJ0MnRWcVZXZEdyWmRHdTFRMStqUm9MUGp4QkpTTTYrdUEwYXVY?=
 =?utf-8?B?ZEJiNkR3bzZFL2dTcmFFZnpIaXFzL0xxTnNCU3hqV2twNTlJM09yNnhLNExi?=
 =?utf-8?B?cm5vMjJSTTNHSlJsdHlYclJEQnM4SXJrL1FDMjdDVlBOVlRSWmROTzlydWQx?=
 =?utf-8?B?NjU5SkdsN21QRjJSb2R1eEorMXlpQmxmS1hzbUh4UEY5VnZkQU1nMzhLVWV0?=
 =?utf-8?B?b0FLSGxUbW9RWVdLR2hKSDZXNktYTlYxU1hVWWV4K0E5bzNWWjF5RWVkeU9l?=
 =?utf-8?B?R25hbTlJRmZKZzVDTklZZ1NPREZzbmYzUHI2ajBnNndBMmU2VVpYcTY2Q1dC?=
 =?utf-8?B?TTdPTkllbUlmR1VHS1F5SkNjWSsxb0cyeHlyREdmbFBnb04zVEpLK2RMdkE3?=
 =?utf-8?Q?EqsgTnl6UCuhTz+Bfl?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63183349-7232-4869-da83-08df5480b78a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:39:52.5560 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gViRvkUpz/HOJjFCEF01Tfzf+Mvi2+O2rXBQAGAoo2DCDRYW7eaFQX63zQIrVTGY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS8PR12MB701141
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------OJGz29avg5aMu16EeQE3tFfQ
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026-12-04 09:41, Mukul Joshi wrote:
> remote->peer[] is only set up for active vPod members other than this
> GPU, but the import ioctl and HELLO processing only range-check the
> accelerator id. An unused id makes connection setup run on a zeroed
> peer: an uninitialized mutex and scheduler entity, and GPU address 0.
>
> Reject such ids in the import ioctl, connection setup and HELLO
> processing.
>
> Fixes: 8c583a03f24c ("drm/amdgpu: Implement UALink handle import ioctl")
> Fixes: aa574f2570d6 ("drm/amdgpu: Resync UALink ring wptr after reboot")
> Signed-off-by: Mukul Joshi<mukul.joshi@amd.com>
> ---
> v1->v2:
> - Add the Fixes tag.
>
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 33 ++++++++++++++++++++++
>   1 file changed, 33 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index 0ce5faccfda7..6dcaf297a496 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -58,6 +58,8 @@ static void amdgpu_ualink_reset_peer_rings(struct amdgpu_device *adev,
>   					   u32 remote_accel_id);
>   static int amdgpu_ualink_ring_resync_ptrs(struct amdgpu_device *adev,
>   					  u32 remote_accel_id);
> +static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
> +					 u32 accel_id);
>   
>   #define STRIP_NPA(addr)						\
>   	(((u64)(addr) & ~AMDGPU_UALINK_NPA_ADDR_GPUID_MASK))
> @@ -2280,6 +2282,13 @@ static void amdgpu_ualink_process_hello_msg(struct amdgpu_device *adev,
>   		return;
>   	}
>   
> +	if (!amdgpu_ualink_peer_is_set_up(adev, sender_acc_id)) {
> +		dev_err_ratelimited(adev->dev,
> +			"HELLO: sender AccId:%u is not in the vPod\n",
> +			sender_acc_id);
> +		return;
> +	}
> +
this check is not needed if adding check inside 
amdgpu_ualink_import_handle below
>   	conn_state = &adev->ualink.conn_state[sender_acc_id];
>   
>   	/* Check if connection is already established. If yes, then receiving HELLO msg
> @@ -2353,6 +2362,9 @@ static int amdgpu_ualink_setup_connection(struct amdgpu_device *adev,
>   	struct amdgpu_ualink_connection *conn_state;
>   	int r;
>   
> +	if (!amdgpu_ualink_peer_is_set_up(adev, remote_acc_id))
> +		return -EINVAL;
> +
this is redundant if adding check inside amdgpu_ualink_import_handle 
below, as both local and remote path do the validation.
>   	conn_state = &adev->ualink.conn_state[remote_acc_id];
>   
>   	/* Connection state management goes through different states.
> @@ -3899,6 +3911,13 @@ int amdgpu_ualink_import_handle(struct drm_device *dev,
>   		return amdgpu_ualink_local_import(adev, remote_acc_id,
>   						  &handle, fd_out);
>   
> +	if (!amdgpu_ualink_peer_is_set_up(adev, remote_acc_id)) {
> +		dev_dbg(adev->dev,
> +			"IMPORT: remote AccId:%u is not in the vPod\n",
> +			remote_acc_id);
> +		return -EINVAL;
> +	}
> +
>   	xa_lock(&adev->ualink.imp_xa);
>   	imp_xa_node = xa_load(&adev->ualink.imp_xa, handle.handle_lo);
>   
> @@ -4506,6 +4525,20 @@ static inline enum amdgpu_ualink_addr_mode ualink_addr_mode(struct amdgpu_device
>   	return adev->ualink.info->vpod.addr_mode;
>   }
>   
> +/*
> + * remote->peer[] (lock, scheduler entity, ring addresses and sizes) is only
> + * set up for members of the activation-time snapshot, excluding this GPU.
> + */
> +static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
> +					 u32 accel_id)
> +{
> +	struct amdgpu_ualink_remote *remote = to_remote(adev);
> +
> +	return remote && accel_id < AMDGPU_UALINK_ACCEL_MAX &&
> +	       accel_id != ualink_accel_id(adev) &&
> +	       test_bit(accel_id, remote->active_accel_bits);
> +}
> +

accel_id != ualink_accel_id(adev) check can be dropped asamdgpu_ualink_is_local_accel() above already handle the accel_id for 
local accelerators including adev itself. Regards, Philip

>   /*
>    * address mode and NPA address for ring wptr, rptr, wb status, wb data
>    *

--------------OJGz29avg5aMu16EeQE3tFfQ
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-04 09:41, Mukul Joshi wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261204144157.965052-1-mukul.joshi@amd.com">
      <pre wrap="" class="moz-quote-pre">remote-&gt;peer[] is only set up for active vPod members other than this
GPU, but the import ioctl and HELLO processing only range-check the
accelerator id. An unused id makes connection setup run on a zeroed
peer: an uninitialized mutex and scheduler entity, and GPU address 0.

Reject such ids in the import ioctl, connection setup and HELLO
processing.

Fixes: 8c583a03f24c (&quot;drm/amdgpu: Implement UALink handle import ioctl&quot;)
Fixes: aa574f2570d6 (&quot;drm/amdgpu: Resync UALink ring wptr after reboot&quot;)
Signed-off-by: Mukul Joshi <a class="moz-txt-link-rfc2396E" href="mailto:mukul.joshi@amd.com">&lt;mukul.joshi@amd.com&gt;</a>
---
v1-&gt;v2:
- Add the Fixes tag.

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 33 ++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 0ce5faccfda7..6dcaf297a496 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -58,6 +58,8 @@ static void amdgpu_ualink_reset_peer_rings(struct amdgpu_device *adev,
 					   u32 remote_accel_id);
 static int amdgpu_ualink_ring_resync_ptrs(struct amdgpu_device *adev,
 					  u32 remote_accel_id);
+static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
+					 u32 accel_id);
 
 #define STRIP_NPA(addr)						\
 	(((u64)(addr) &amp; ~AMDGPU_UALINK_NPA_ADDR_GPUID_MASK))
@@ -2280,6 +2282,13 @@ static void amdgpu_ualink_process_hello_msg(struct amdgpu_device *adev,
 		return;
 	}
 
+	if (!amdgpu_ualink_peer_is_set_up(adev, sender_acc_id)) {
+		dev_err_ratelimited(adev-&gt;dev,
+			&quot;HELLO: sender AccId:%u is not in the vPod\n&quot;,
+			sender_acc_id);
+		return;
+	}
+</pre>
    </blockquote>
    this check is not needed if adding check inside&nbsp;<span style="white-space: pre-wrap">amdgpu_ualink_import_handle below</span>
    <blockquote type="cite" cite="mid:20261204144157.965052-1-mukul.joshi@amd.com">
      <pre wrap="" class="moz-quote-pre">
 	conn_state = &amp;adev-&gt;ualink.conn_state[sender_acc_id];
 
 	/* Check if connection is already established. If yes, then receiving HELLO msg
@@ -2353,6 +2362,9 @@ static int amdgpu_ualink_setup_connection(struct amdgpu_device *adev,
 	struct amdgpu_ualink_connection *conn_state;
 	int r;
 
+	if (!amdgpu_ualink_peer_is_set_up(adev, remote_acc_id))
+		return -EINVAL;
+</pre>
    </blockquote>
    this is redundant if adding check inside&nbsp;<span style="white-space: pre-wrap">amdgpu_ualink_import_handle below, as both local and remote path do the validation.</span>
    <blockquote type="cite" cite="mid:20261204144157.965052-1-mukul.joshi@amd.com">
      <pre wrap="" class="moz-quote-pre">
 	conn_state = &amp;adev-&gt;ualink.conn_state[remote_acc_id];
 
 	/* Connection state management goes through different states.
@@ -3899,6 +3911,13 @@ int amdgpu_ualink_import_handle(struct drm_device *dev,
 		return amdgpu_ualink_local_import(adev, remote_acc_id,
 						  &amp;handle, fd_out);
 
+	if (!amdgpu_ualink_peer_is_set_up(adev, remote_acc_id)) {
+		dev_dbg(adev-&gt;dev,
+			&quot;IMPORT: remote AccId:%u is not in the vPod\n&quot;,
+			remote_acc_id);
+		return -EINVAL;
+	}
+
 	xa_lock(&amp;adev-&gt;ualink.imp_xa);
 	imp_xa_node = xa_load(&amp;adev-&gt;ualink.imp_xa, handle.handle_lo);
 
@@ -4506,6 +4525,20 @@ static inline enum amdgpu_ualink_addr_mode ualink_addr_mode(struct amdgpu_device
 	return adev-&gt;ualink.info-&gt;vpod.addr_mode;
 }
 
+/*
+ * remote-&gt;peer[] (lock, scheduler entity, ring addresses and sizes) is only
+ * set up for members of the activation-time snapshot, excluding this GPU.
+ */
+static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
+					 u32 accel_id)
+{
+	struct amdgpu_ualink_remote *remote = to_remote(adev);
+
+	return remote &amp;&amp; accel_id &lt; AMDGPU_UALINK_ACCEL_MAX &amp;&amp;
+	       accel_id != ualink_accel_id(adev) &amp;&amp;
+	       test_bit(accel_id, remote-&gt;active_accel_bits);
+}
+</pre>
    </blockquote>
    <pre wrap="" class="moz-quote-pre">accel_id != ualink_accel_id(adev) check can be dropped as <span style="white-space: pre-wrap">amdgpu_ualink_is_local_accel() above already handle the accel_id for local accelerators including adev itself.

Regards,
Philip

</span></pre>
    <blockquote type="cite" cite="mid:20261204144157.965052-1-mukul.joshi@amd.com">
      <pre wrap="" class="moz-quote-pre">
 /*
  * address mode and NPA address for ring wptr, rptr, wb status, wb data
  *
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------OJGz29avg5aMu16EeQE3tFfQ--
