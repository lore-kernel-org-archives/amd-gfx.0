Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B53D606A32C
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 20:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vXFXqwv5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0070010E4DB;
	Wed,  2 Dec 2026 20:44:45 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012003.outbound.protection.outlook.com
 [40.107.200.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A63410E6B6
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 20:44:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WGa90XT/0fnGwuvVhlkLJ8sZJRiiMKDTZFKI2D7hgrdc9w1Yc6gG+fCDSC64EjIwpUCCEhUjKcp6mkcGCLj17LT+q1dWNpPHUFanxjkRR7fyMyQ7zPT99XWdVB/ijYMB92ZZNdUwjuLlG99l6NNdCRI4K9T5eqi7m/SAj9vJALxvy7QiObXU0iKs9Ss81BVXRdWooPlQHI60ruepudy/RRrwN/VDL8xLL8m/P0WBY1iuHxM+Xz6HXKbdgSgSq0WD5xdgr/XdweOq5Nx9ni0amjDc9z8shsWN3m8jAtgTdyQXisinnC4b5xROhhhdUrFBPTjoVuXut/ZVq8aZGu51lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vcBYZE+4lnriw3DEogJvh1E52TRY6hIIvy96NfR3RpY=;
 b=W8G0UO28ptPVzBKG5fwthDImPE22v9aV2i/VDxpaTCqp70smw4bZMEqinUwfKRzMJXE5XNI4yoGedmWKUboDrngeucHHT5i1JFvV8q/bvnGafx5R/UuQb0n+yA0k+3k4yYBVFvLw3rab9uk6DNdSj+MdiqXcmAx2L6/Ned4MgVXnav7evkCzTm2+zb74ScrXcpEkp3ZnMTOPjxo4jav4yAdyxc77tIviKh4DJuvVwW7PdbNhUeWkxDy2NiySuy6/o2kRiziEcYX0pgsDX/RUi6taF5+xfXKYFMNH+0HbF3l5g0MxA7dI2/KvVI3XRScA5OysoQF+BSMz0Xy21mdMng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vcBYZE+4lnriw3DEogJvh1E52TRY6hIIvy96NfR3RpY=;
 b=vXFXqwv5ksWOMkYTfUnyp8HX7wUA9vihSd75zoyzS11OCsviD/z5vODw3pIGIXDxdd2A6ISf0SOZIcGnQ4CBW8UhDY8YXERH3JDz1UF+wsHISNwcWfRm4A9Xe5ajoyZkU04CyAzeJYH4D3TeqL7SWTSRZPmhXY6sqIbyzB0X2wc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by IA0PR12MB8696.namprd12.prod.outlook.com (2603:10b6:208:48f::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:44:34 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 20:44:34 +0000
Message-ID: <c7b606a7-fb7e-4e6c-8853-1865cc567cec@amd.com>
Date: Wed, 2 Dec 2026 15:44:32 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv2] drm/amdgpu: allow sparse UALink accelerator IDs in pPod
 validation
To: Mukul Joshi <mukul.joshi@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Harish.Kasiviswanathan@amd.com, philip.yang@amd.com
References: <20261130171854.489910-1-mukul.joshi@amd.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <20261130171854.489910-1-mukul.joshi@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0186.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:f::29) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|IA0PR12MB8696:EE_
X-MS-Office365-Filtering-Correlation-Id: 986b1dd2-58f5-4392-924e-08df50b5126a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|56012099006|10067099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: H+ZsFEnMdQoUtlaIRMtZm9U0cAX882OL8O9TUfyEopvMgWdul7krsVMNPwYA47XGxcPbFi9lTJ93X7jKOUe5yE0V4++WOKs90TKR55tAq0HCze10cvKUMnLs66Asy01+qbJLcYOoh+C1WHJNqNTv+xYDoe3XoqsOxtvLypqBsTsYn8+d8hHkp7JWLVKSLN1BhqInCrperI3GaadkropCIv5htntWjS3Q0Aqnbgp9Cv35n9jYeI7LhetQleLW4sDYZpN1U35QSCotyvbDHKgdqG5PkJj3ckvNkrysCUS0MWkiXNV9VqDrh5MlckVS0LhZUcjk2Ugc+oSk0l+OqPegZBDbYa/AehU2OoNHImTOEx4C3rdVePtMoUHtpeggf0tWX49h86LtE+TyodgktISv148R+jS4h9L0Nsvx58a8hle6IUypk3vAhIDJwYB1AW5FEc+vEWt4LpfePs615rAKGI44M6yyiIsmh1bEqsBk649O6Ez3l9w6brYUSr/r98YwoPFOOJIaK/shgEYf67WqOgRdzYC7XNxvF/RE5iMjdMTCLE2IqjLdCJg0PGu9VukCFwd5YdpddWe9cH+KjXktn5BlQhOkfatOl3VyQo6en9ya1t04pUB9WwJ3eQHYP2cZVnV7eoq0kualuEnnX8uEbpm7DHQzCnOpsLpSSlKki9o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(56012099006)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?blNHVUVDMUZIMzVsZEh0VG9lTlVjZWZkZllseDczaHNUZm5TOWxUL05SSTdl?=
 =?utf-8?B?bUtjWi9SSkFZOEtOZk9GRDBBWkNMQmhXZFlLdWVRcHFDQmIwYlJDY1c4WFEz?=
 =?utf-8?B?RWdvMDNGTnlxdjdCUThUSVArVmJ2MGN3VVk1MDgrMksrNHVVam9OYm5iMGo4?=
 =?utf-8?B?YkZBb1pLbnRVNHlwSGVYRUEvWmtzRzRNMXFPcHN3TEhIdGRrMERaQVBsSFlj?=
 =?utf-8?B?TWRkMEVhZjFlTVZ3QlBkaTN4Z2poRytTeXphMTZCNG1ENVF3cmloSmRWd3NP?=
 =?utf-8?B?NEVGUks1SVhKYlJJOWZQdGI3MmswdmFUdkdxVkZBRE9Dd3l5aUMwTHYxTHNy?=
 =?utf-8?B?dXk5TjQ5MlBjUHNhQVRqNG1OZWlkclpSTDRqYnhpd0JqaEVEaEpTSUhUcCtv?=
 =?utf-8?B?TXRhV1V6dXpwKzU5TVMrcUlIWldqeEw4Tmg5VHV4N1ZuSEZYM1VwK2ZrT2tE?=
 =?utf-8?B?R2NzWXdRZUxXM3Jic3JteU13ODh4cU1Ic0s0cGhFcHdsK3FraEg5aEdLN1dD?=
 =?utf-8?B?L3FEelJ3WDNrWUdTQ1U2UlZXZG9DbXlJN3JrWkZWb0VJZnJ5clRaVVZyUmR2?=
 =?utf-8?B?aTk0UmdpU0VESUNoa2pTQzQyZ1RqRm4rNENscGF4N3g1U2Yvelh5aHExZ0g1?=
 =?utf-8?B?SENoajQxWlYrSEtHRUJoeDB1ck9udzQxanA3aHJaN1lWUlE3RVdPdjhBWlFh?=
 =?utf-8?B?RC9TT3p0TVJzOFVDQlc0MGlMOWZycE1PVzk0d0ltVDA3bnpIQmtNdjZsekYw?=
 =?utf-8?B?Z3ZoQWdvTXNBS1ZGM1dFWnp3aU43UHVMREJYL2pGellKRUFta0FuRlF2ZXow?=
 =?utf-8?B?MXR0ckxldVM1OG9vWVhSaFRIVjR1N3VkVGE1SURBMU52WHF1K2paNDczSVh1?=
 =?utf-8?B?MlcxNENVSWlrZ04xaXR0cFA3RGE2alVzWmY5KzU2TTJseWlTdUVUM0VhcUNz?=
 =?utf-8?B?VXA4RXlHemxvdkRkRW11Z2lycng5WE5xMjBhM0N1WFBweUsvdTR2aUozd25z?=
 =?utf-8?B?TE8rVi9ZTmUxR1BYOXlGcFYxcXpGT1lNVjRXNlhEenZIcVBpeE94ZTlzYUlM?=
 =?utf-8?B?K3BoS05XTzAxcjJmdmxuRDYyZjludlRiNnNHOEprLzJVSVoyWXFkRlprSkpG?=
 =?utf-8?B?WlIvb1pLTXdtWDFUazcxMXZJV0Y4TEhRQmt2OXNFTkFJVGxEd2Y2QkNvZ2tD?=
 =?utf-8?B?S1JOSmFXdHlmWWVUdHBybVJhY1ltbE1HUkJWZGNCVEtkTHN3bUNnOUt0TWhw?=
 =?utf-8?B?RWNGTm1wYVA1SHlSVVBZbDk1QUJkRlFYTytQcU90ZFpCL2RDMGlIcnBEV04z?=
 =?utf-8?B?WEQ3dVBMMTRNVENRakhzcDl2dC9kN2ZuMkdRcy8vRTA4Q21iMTN5dkt5cW9S?=
 =?utf-8?B?N1dkV1FndlZ2RUhvY3J1eS9qMEhORDNUQkxrdkRTVjdqUEs2anRIcWVoOWRz?=
 =?utf-8?B?OHlMNUdHd0NzZHh0RTdUQkZjNFNuWlpkbHVVaU9kaHpxTkFqQ0NxZjRrVysv?=
 =?utf-8?B?RlFuOW1CL0pyRmV4MEhLUkhiQ1FKS0U0MmEzd2RPVG9TTHFvc09UYXhNMG4r?=
 =?utf-8?B?Mnd1c1k1cHJxQlpiNTE0NTUyblVUUlNwMTBSUFBGVVRYeWZWU3RwdGkrL0ZL?=
 =?utf-8?B?TjhyM1c3c3NXNlpJNzgyOUF5SzFZVU1ibHI2cUhhR1R2cUxNL3NONE5ILytT?=
 =?utf-8?B?UlpzTlpJeW1zejNQQTVHYXBXTWlSYXpYWUltU08yZWZ3c0tYenhGVktrbW9K?=
 =?utf-8?B?SDQxWUF3MkdVUWIwNFBsS1FvZjdpRTRzZnFwZjhlTXZ0RERjK2RzZ0ZlK0k4?=
 =?utf-8?B?Q0syUGZqZ1B6UFZ1bmkyQ09HK3NuWWh6NWxCdUg2NW5ONkFLWHVlRHI5Z3ZX?=
 =?utf-8?B?b1NtYjdZcE03eEErdnRmaXk0UzBTeUlBa3dDUGRSOVBSVnovcnZlWmtxUHNO?=
 =?utf-8?B?L1pmaVYyVHZVajdOZkdJWWRzcU9VR0prK1VBWldLNUppa1dKS0UydTZiVFBL?=
 =?utf-8?B?T3A4S0VPMjdUYXlCSXpXbW1DQmRlZTlQQ3RYU2N6VEN1Ni9CN05xTXJkNlZN?=
 =?utf-8?B?SkZFby90NDNZbDlUYjcxVllzUVpWNTRYR1JUejg3dXppeDg3NlFyMnF5U284?=
 =?utf-8?B?ekQvZnZNRGM5NFVzMm1hSm1BR3oxbUJDbG1nd1Q2NW9GZ05vQ3ptZjM3RWNX?=
 =?utf-8?B?OGg1R1ZCdUhsM0szNW5ZSXJPYlZVdHVLcFVYYjVPUXZUblkzdnFpTi9Nb1Nw?=
 =?utf-8?B?NlE1RTR3aEloS2RJdUtNWk5kM0FESWxLWkU0d3BvbGdqKy9Kc0tWRHZ4TnZm?=
 =?utf-8?B?UDVtT1ZWOW9BSWZnUElnTWxkdEZQWXV4UU9oYitySnhkM0lKdi9Kdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 986b1dd2-58f5-4392-924e-08df50b5126a
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:44:34.0232 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0MabmmxDVz63dhG79xjE0eO8u+ag73Ijyjd43QSt9Bez3jiH1SHuQp2jxCpG7lnVEDQObVVwNutqPDiqVyKwtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8696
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

On 2026-11-30 12:18, Mukul Joshi wrote:
> The pPod size reported by PSP is the number of GPUs in the physical
> pod, not an upper bound on accelerator IDs. Accelerator IDs can be
> sparse, e.g. a 1-plane/2-GPU-per-node AFM config reports a pPod size
> of 4 for accelerator IDs 0, 1, 4 and 5.
>
> Both __check_ppod_info() and check_ppod_state() rejected any
> accelerator ID >= pPod size, leaving accelerators 4 and 5 stuck in
> the unconfigured state. Bound the accelerator ID by
> AMDGPU_UALINK_ACCEL_MAX instead, which matches the size of the
> per-accelerator bitmaps.
>
> Fixes: af9a280325b5 ("drm/amdgpu: Add sysfs API for UALink physical pod setup")
> Fixes: 448a35158bee ("drm/amdgpu: Assign accel state based on ASP config")
> Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>

The series is

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>


> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 13 +++++++------
>   1 file changed, 7 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index 2d4a17e11a1f..0982d8455b0c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -112,10 +112,11 @@ static bool __check_ppod_info(struct amdgpu_device *adev,
>   			ppod->size, AMDGPU_UALINK_ACCEL_MAX);
>   		return false;
>   	}
> -	if (ppod->accel_id >= ppod->size) {
> +	/* pPod size is a GPU count; accelerator IDs may be sparse. */
> +	if (ppod->accel_id >= AMDGPU_UALINK_ACCEL_MAX) {
>   		dev_dbg(adev->dev,
> -			"Accelerator ID %u greater or equal pPod size %u\n",
> -			ppod->accel_id, ppod->size);
> +			"Accelerator ID %u out of range [0..%u)\n",
> +			ppod->accel_id, AMDGPU_UALINK_ACCEL_MAX);
>   		return false;
>   	}
>   
> @@ -928,9 +929,9 @@ check_ppod_state(struct amdgpu_device *adev,
>   			setup->ppod.size, AMDGPU_UALINK_ACCEL_MAX);
>   		return AMDGPU_UALINK_ACCEL_STATE_UNCONFIGURED;
>   	}
> -	if (setup->ppod.accel_id >= setup->ppod.size) {
> -		dev_dbg(adev->dev, "Accelerator ID %u greater or equal pPod size %u\n",
> -			setup->ppod.accel_id, setup->ppod.size);
> +	if (setup->ppod.accel_id >= AMDGPU_UALINK_ACCEL_MAX) {
> +		dev_dbg(adev->dev, "Accelerator ID %u out of range [0..%u)\n",
> +			setup->ppod.accel_id, AMDGPU_UALINK_ACCEL_MAX);
>   		return AMDGPU_UALINK_ACCEL_STATE_UNCONFIGURED;
>   	}
>   	return AMDGPU_UALINK_ACCEL_STATE_PPOD_CONFIGURED;
