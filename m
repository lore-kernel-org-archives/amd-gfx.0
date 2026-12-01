Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244B2606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kg0VVO6Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4EA010E926;
	Tue,  1 Dec 2026 06:17:48 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010001.outbound.protection.outlook.com [52.101.85.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CF8410E586
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 06:17:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mx7L0hVop4O4aloZ1vDn91fAc2m7bh8lv13PuXQjGQs3tsAmTQtiCUD1L91GhtRMJpb7+ZalW47TiCeObjE3yYosQIZcxKbR0Y+CQL/BxkJhDBHn7o6TtpgmrhFadG/l1CAm0V7MlSoKjsYC5SdhYtg0miaj0e9u7a91JuuTB3floQur4AWAf8U45t2/C/dxsUm5+FDQKKcLZpPzc68vPFFF9dE2zMsiPdNIB+LK3WtYFvwZt+AZStaxzsby57QG2tIBCLBiFvcKRnTfjCxJ16rMeURORQlLpPez1GuDMVltaABN3Zp+L6gp5XgciXgWsc7Mp/ZJgfpuTGfGxFNgOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4NEvFvy8bS7MPaM+IYj53fhGvVLBy3Kpognp+9vBGz0=;
 b=zLKcbPMr/vE/RZr6Mf2dzCBsV5cpepgBbfjlp7qzXBouCDlyEHCJtr4NRU7S6vegU5v12cJL41ngFGHF/2zVS5zewlz0ADl4Lysn7mYyxA6E7Nk7nfORkDJlVyOox6bKoEddSxGkmWW/PBgJ6xoomIm2jiFMNFZkquoMDKzm+JOLpsFHRN8FsrpXabaIXDJ5Tfxbj1i3AC9dCCn4LAVkhaWzgc/z7XV5rvHpS1hEXxgm9wKFY2SVYK7D17Vy60ShpeRK7if3LLsp8lwfuzIXMsCAXLqS2mG3F8f4d1UkWZlq9HtF7i/gNx45L0WatD0XXGuSc5WKORmx+Cx84wVbSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4NEvFvy8bS7MPaM+IYj53fhGvVLBy3Kpognp+9vBGz0=;
 b=kg0VVO6YZmsULZID130wpmZSxwyFtaeS5EbbZijoQKFM2YT2p5DXa/DcwroxSt53+kl/0j8zLn1oGlrqP5T1baGVEkc71w0jZ28rLyx6n3NZw+lMO05ipAoA2aQIQh0m9VpQyV4/yCLcrm46SfgxDKAjbIf4gjKDRzlMEpp9Emk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by PH8PR12MB6818.namprd12.prod.outlook.com (2603:10b6:510:1c9::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 06:17:39 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:17:38 +0000
Message-ID: <1c16d4dc-e69b-4532-b83d-e6610f0494fd@amd.com>
Date: Tue, 1 Dec 2026 14:17:30 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 8/9] drm/amdgpu: fix the HMM range handling for KFD SVM v2
To: christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org, natalie.vock@gmx.de,
 Alexander.Deucher@amd.com, Felix.Kuehling@amd.com, Philip.Yang@amd.com,
 timur.kristof@gmail.com, cascardo@igalia.com, tvrtko.ursulin@igalia.com
References: <20260928151041.1857-1-christian.koenig@amd.com>
 <20260928151041.1857-8-christian.koenig@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20260928151041.1857-8-christian.koenig@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0027.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::12) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|PH8PR12MB6818:EE_
X-MS-Office365-Filtering-Correlation-Id: 75cf957d-d08b-4b76-9daa-08df4f72cc51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|260925021311599003|260925022911599003|4143699003|261022105027099003|11063799006|260925021911599003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: /aP2U/2FK1MtaCfUFMnNnsubsfmU/Gpi0XXHC+8Bk0WjuRZkk4waWUPXrUDNhlYyOWF7Q4lP45arfJmR8fYFG5vKHahxoqKamgPSDFktIkpFF8GEGoaMMgbrEm59d7NQSAeHTRWMGunefWxX4MP+macKK7gDAtofhqbUSZrEJ65jStOzjmiZppnniuo1TTrrMNe6CRjbVKGtfYfiWfv00Q3t27LvF6BcsVR5FEAVHoHawpvW3X9IFTvxU9c+GuWHChN/0hZXen+EE3UumT5r6STam98w2TEgxJfbqxRdbXBEZtXF7Y5wS8s5p5ej/h6cg7nUJPwd60pkeK1W2/kEmcSjWGUPJtGuLPcWFxPL3zhBdio02luZh3KBjstPDAmtoef/2kHCimBRhKUpSDq9g1tNXnXBLBu4bJvDB/WT/vCp9DjeUfRt7VHkwOcwVK75AtfEfiGBCsy6bt+fOaR/YOKCx5cBb6Zg6deu9NiOtc9vI2eeXwsCaM680cLst1Liq2vE7TtbyM20FALyL6zXIA2js2E0qMKiRK6iQrlyRPpT7lSk7zFspu9zx9wB27768xgwvCymvcXsWZAA/m85VT+H32syaZ0xxmOGiJgEHo1ssiW40PMz3Cpt/gNtFPauGO5tb3rRG1AK2oLwqMLpOPSPMHUP2PHs+/6tmFM3xng=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(4143699003)(261022105027099003)(11063799006)(260925021911599003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(22082099003)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OFlFc0ptZy9aMlFDZzdvU0VLRk1UK2NNVXY2ZFhyOXdTRWIyNmJzdUtxVllk?=
 =?utf-8?B?K2Y3VTBHS0JVb2F1ZEROT2NVbW9rTnY3OFJ0RDB6Sm5ZTU9la1RuZjFvTmo1?=
 =?utf-8?B?MlpkTEltYUFXMVMxNGVwOHJ6MWZIVzZGMmNOeldET3NvTHNxaXNPcGxQTlp3?=
 =?utf-8?B?a0NiN3VDcCtJeUFKRjVnR29rYy9hNHEzclRPNkpaUk5QUzJrejh1ZHk1L3RS?=
 =?utf-8?B?OXB1ZGJuTjIwMGdpc2dXb2Z0b3Mxam03cDF1VzVHcGlwOEJlWDZncExkNkQx?=
 =?utf-8?B?NWIrTDhkK1QrL2h3b2ljRU1vMWpmYU91RzQ0TEVSNUVmVi9BczNHbkp5RUJj?=
 =?utf-8?B?Uys4SjhZUitGTVRpYUdadTdYSjNoekZhMkNxWkpJeHdWZ0t4bWJkVzRJQzZ0?=
 =?utf-8?B?R3JJZE80TllGVS9tbWFRcGdMRWNKcDYyaC9LZ1B2VlVSZVpEbm55WDkrRWVQ?=
 =?utf-8?B?NmliNWNMT1QrdmJzdHYrMUNuL1dkaGt4UW5tTGxXM0dBT1R1aEhpcjg0R2hq?=
 =?utf-8?B?M21PUUs3bEc5QzFRdGFMM0FhS3NHS29iUTBaQlFQMlZqbUdPZi9lWEFTQXBY?=
 =?utf-8?B?YWpOTzFoTmVGaGVwMU9TTGgrTmV6MmR4RGxxT0Z3QXMzWUw4b01BY3kxblZk?=
 =?utf-8?B?cW9VVjJFNlhzbFJqY1ZjZkJEN2M3RUhaaXE4Ymt0VmhOYXdJaEQ0TWhHUitI?=
 =?utf-8?B?U0t6WHBBUkE3MjY0anYrSmh1OW9pYlQzK3pheDZkTDJUWFBEREQzM29uTUNY?=
 =?utf-8?B?SDBjL21RRmNiVGxlYU4rQTZQVDRPMEtNekZEaWl1bzF5amIwc2lNU1o0R0o2?=
 =?utf-8?B?RFhQK1BOdjZXaHdLN0JwRkJDQ1lYNUEzRlpRTklXRTFoTkgyc1NsekxQSG9D?=
 =?utf-8?B?UnJPVThNVGREZ3g4cG5GekJZb3l4aWZDUzFsRXpLQ3BwSG9FcEdaZHYwSnJm?=
 =?utf-8?B?alZpT2ZmUEc0WndTZGpCeng5bzJuR0NmeTJ5NjJHcUllOVpuczRTMndPSWpE?=
 =?utf-8?B?U05pRk5XWW9WYTZSZ1FZbHh0TVJOSENNNkMyZkxIQVo2ZEVMaHg0RXA4R3h5?=
 =?utf-8?B?eFdkaTVHMWFMYmFBZGM3N1cyakpEa1RCTGtFanRPc3BwQjBjZG9nOGhmN2kr?=
 =?utf-8?B?SC9vVDB0RkhjcHR0T0hIS1dkekMvbjFBOXdGL0d0eExHQjZwSW4yZ1dMUmkv?=
 =?utf-8?B?cHBiZk5tSm9Hb253bXZVZkIzMHd6Si9Xb250d0RabGZ0VXlEcWVMcE9pZzhJ?=
 =?utf-8?B?MityejNkRkpGU3pTcjhFbVJtYVFES0hCMWFMQWU5SzRLWjJ5WFpqVEpQYUUw?=
 =?utf-8?B?SXByS0dLUS9Scllicm1mTkRNK3J2Uzl0WENnbjc4RzZvaTFxSVpVb1hSeGdt?=
 =?utf-8?B?U0dNKzRJcmswYlpXRzJRd014QXJHZ3kwSTJwYVNIb2ozbWtNQnZ1akpRNnpM?=
 =?utf-8?B?dUZuTGw0RER0aHEwWGdrZ2NXa2RKU0R2TG5FV1YxNHJvc0daN04yUzBxSnYr?=
 =?utf-8?B?N1BjZGZMR1hka1lna0ZvVDV2RldoMWNjTVVrbHRHUTg2NVNNM0YycjZ0bUc1?=
 =?utf-8?B?RjdJZ3FqSVRHYmZFMkFYK21QNG00NEMzVGUyVWl6eFR1NnhjUmtlS2VhbDc1?=
 =?utf-8?B?V1VKdmpjbk9ReDBvNmh1ZU45MTVtV2wwNGEzaUpLalFaZ1RrZ0VTRWZ4TzJv?=
 =?utf-8?B?eGI2T2VqQThaTWQyeFEzaml6Njc2UDczekJIZUFsODVsTm1NbC82SkMzSEd4?=
 =?utf-8?B?OEVJd0xuSHNDcCs5ai84Q2tDYnltY2p0VExtSitjeGdTaS82RFNQN3dVcDls?=
 =?utf-8?B?Z2hZenZRUzdBK0JaWkh3QS96ZnorbTVmaFB3QVZ3M0VXQkJpZ2NsT0U0RGFx?=
 =?utf-8?B?c2Z1U28zT1l1Sk5WMmVGSnBkRm9JL0ZFRXFsTld6ZityN2lJSFlYSTAreFlT?=
 =?utf-8?B?TGxBc01WVDM0ODhqSTJydnZ6dlE0S053NS9uejFMVFNWYnduaEdrbU1LTmxD?=
 =?utf-8?B?d1FMcHRHcitVMWx4T1FTT2dVQkdOL3dSTmZXdXRtTHg1SnlvKzBNcnBxVUNp?=
 =?utf-8?B?bStJZEk4dDljdzJLa1JoWGxWNDA2M1BQeUpYODE0SzFVQTFtSUJhVGxCSUp1?=
 =?utf-8?B?UFUzZWJVV0V4WmFzMEJaUytmRmxVUkxiUExzWFlpaXkrY1NTNXVEVHh2QmlE?=
 =?utf-8?B?VCs4S004R202SVVLZlc2K2M2K1JxZFE2Y1laT3IrUW04YytDRjFwZGtGVmhG?=
 =?utf-8?B?eTNBb200Z1JqbjB2L1hrUDBqRmp5S20xVDVIQ0IzWWwyWkVtMmZSU3EvdGow?=
 =?utf-8?B?M2tLZTNVMXdKaVdFZ21YejNoQm4zVlBZLyt3WXMyd0xWSDdpOXFIZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75cf957d-d08b-4b76-9daa-08df4f72cc51
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:17:38.7055 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tBPan0/lqh0yTunawOb9c02p1ZMqLnhFWl8loZgXceln2E4Lm57nGRHlbzxBqVLmeY3yqjDOtNaBW36vP7ef1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6818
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



On 9/28/2026 11:10 PM, Christian König wrote:
> It's mandatory that we have this check inside the VM handling or
> otherwise page table allocation and filling PTEs doesn't work correctly.
> 
> This allows to remove the buggy SVM range lock, but that's not part of
> this patch set.
> 
> Only compile tested!
> 
> v2: fix broken compile after ualink merge
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c    | 13 ++++----
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        | 10 ++++--
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h        |  4 ++-
>   .../gpu/drm/amd/amdgpu/amdgpu_vm_internal.h   | 10 ++++++
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c          | 32 ++++++++-----------
>   5 files changed, 41 insertions(+), 28 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index b7975c77b1fe2..c1bb74cb45eda 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -2058,7 +2058,7 @@ static int amdgpu_ualink_unmap_npa_addr(struct amdgpu_device *adev,
>   
>   	r = amdgpu_vm_map_range(adev, vm, true, false, NULL, npa_addr,
>   				npa_addr + size - 1, pte_value, 0, 0, NULL,
> -				NULL, &vm->last_update);
> +				NULL, NULL, &vm->last_update);
>   	if (r) {
>   		dev_err(adev->dev,
>   			"Failed to unmap NPA addr (%llx) from NPA VM\n", npa_addr);
> @@ -2111,7 +2111,7 @@ static int amdgpu_ualink_map_npa_addr(struct amdgpu_device *adev, u64 npa_addr,
>   	r = amdgpu_vm_map_range(adev, vm, true, false, NULL, npa_addr,
>   				npa_addr + size - 1, pte_flags, offset,
>   				adev->vm_manager.vram_base_offset,
> -				bo->tbo.resource, NULL, &vm->last_update);
> +				bo->tbo.resource, NULL, NULL, &vm->last_update);
>   	if (r) {
>   		dev_warn(adev->dev,
>   			"Failed to map NPA addr (%llx) into NPA VM\n", npa_addr);
> @@ -2649,7 +2649,7 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
>   					npa_addr, npa_addr + size - 1,
>   					pte_flags, 0,
>   					adev->vm_manager.vram_base_offset,
> -					bo->tbo.resource, NULL,
> +					bo->tbo.resource, NULL, NULL,
>   					&vm->last_update);
>   
>   		if (r)
> @@ -2785,7 +2785,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>   
>   		r = amdgpu_vm_map_range(adev, vm, true, false, NULL,
>   					npa_addr, npa_addr + size - 1,
> -					pte_value, 0, 0, NULL, NULL,
> +					pte_value, 0, 0, NULL, NULL, NULL,
>   					&vm->last_update);
>   
>   		if (r)
> @@ -4572,7 +4572,8 @@ static int amdgpu_ualink_npa_vm_map_range(struct amdgpu_device *adev, struct amd
>   	r = amdgpu_vm_map_range(adev, npa_vm, true, false, NULL,
>   				npa_in_pages, npa_in_pages + size_in_pages - 1,
>   				pte_flags, offset, adev->vm_manager.vram_base_offset,
> -				bo->tbo.resource, NULL, &npa_vm->last_update);
> +				bo->tbo.resource, NULL, NULL,
> +				&npa_vm->last_update);
>   	if (r)
>   		dev_dbg(adev->dev, "failed %d to map npa 0x%llx to NPA VM\n", r,
>   			npa_in_pages << AMDGPU_GPU_PAGE_SHIFT);
> @@ -4606,7 +4607,7 @@ static int amdgpu_ualink_npa_vm_unmap_range(struct amdgpu_device *adev, struct a
>   	r = amdgpu_vm_map_range(adev, npa_vm, true, false, NULL,
>   				npa_in_pages, npa_in_pages + size_in_pages - 1,
>   				pte_flags, offset, 0, bo->tbo.resource, NULL,
> -				&npa_vm->last_update);
> +				NULL, &npa_vm->last_update);
>   	if (r)
>   		dev_dbg(adev->dev, "failed %d to unmap npa 0x%llx from NPA VM\n", r,
>   			npa_in_pages << AMDGPU_GPU_PAGE_SHIFT);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 77ddb7fa96fb0..55bfe4eebc190 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1115,6 +1115,7 @@ amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
>    * @vram_base: base for vram mappings
>    * @res: ttm_resource to map
>    * @pages_addr: DMA addresses to use for mapping
> + * @hmm_range: to check validity of DMA addresses
>    * @fence: optional resulting fence
>    *
>    * Fill in the page table entries between @start and @last. Allocate and free
> @@ -1128,7 +1129,9 @@ int amdgpu_vm_map_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   			struct amdgpu_sync *sync, uint64_t start,
>   			uint64_t last, uint64_t flags, uint64_t offset,
>   			uint64_t vram_base, struct ttm_resource *res,
> -			dma_addr_t *pages_addr, struct dma_fence **fence)
> +			dma_addr_t *pages_addr,
> +			struct amdgpu_hmm_range *hmm_range,
> +			struct dma_fence **fence)
>   {
>   	struct amdgpu_vm_tlb_seq_struct *tlb_cb;
>   	struct amdgpu_vm_update_params params;
> @@ -1161,6 +1164,7 @@ int amdgpu_vm_map_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	params.adev = adev;
>   	params.vm = vm;
>   	params.pages_addr = pages_addr;
> +	params.hmm_range = hmm_range;
>   	params.needs_flush = flush_tlb;
>   	params.override_pte = allow_override && adev->gmc.override_pte;
>   	INIT_LIST_HEAD(&params.tlb_flush_waitlist);
> @@ -1463,7 +1467,7 @@ int amdgpu_vm_bo_update(struct amdgpu_device *adev, struct amdgpu_bo_va *bo_va,
>   		r = amdgpu_vm_map_range(adev, vm, flush_tlb, !uncached, &sync,
>   					mapping->start, mapping->last,
>   					update_flags, mapping->offset,
> -					vram_base, mem, pages_addr,
> +					vram_base, mem, pages_addr, NULL,
>   					last_update);
>   		if (r)
>   			goto error_free;
> @@ -1673,7 +1677,7 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
>   
>   		r = amdgpu_vm_map_range(adev, vm, true, false,
>   					&sync, mapping->start, mapping->last,
> -					0, 0, 0, NULL, NULL, &f);
> +					0, 0, 0, NULL, NULL, NULL, &f);
>   		amdgpu_vm_free_mapping(adev, vm, mapping, f);
>   		if (r) {
>   			dma_fence_put(f);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> index a6f6541758609..9b07df5a2b816 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> @@ -469,7 +469,9 @@ int amdgpu_vm_map_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   			struct amdgpu_sync *sync, uint64_t start,
>   			uint64_t last, uint64_t flags, uint64_t offset,
>   			uint64_t vram_base, struct ttm_resource *res,
> -			dma_addr_t *pages_addr, struct dma_fence **fence);
> +			dma_addr_t *pages_addr,
> +			struct amdgpu_hmm_range *hmm_range,
> +			struct dma_fence **fence);
>   int amdgpu_vm_unmap_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   			  bool unlocked, struct amdgpu_sync *sync,
>   			  uint64_t start, uint64_t last,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> index db748e8b3bf38..8a0e5fcbd55ba 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> @@ -26,6 +26,7 @@
>   
>   #include <linux/types.h>
>   #include <linux/list.h>
> +#include "amdgpu_hmm.h"
>   #include "amdgpu_vm.h"
>   
>   struct amdgpu_device;
> @@ -72,6 +73,13 @@ struct amdgpu_vm_update_params {
>   	 */
>   	dma_addr_t *pages_addr;
>   
> +	/**
> +	 * @hmm_range:
> +	 *
> +	 * Used to check the validity of pages_addr.
> +	 */
> +	struct amdgpu_hmm_range *hmm_range;
> +
>   	/**
>   	 * @job: job to used for hw submission
>   	 */
> @@ -156,6 +164,8 @@ static inline int amdgpu_vm_begin_critical(struct amdgpu_vm_update_params *p)
>   	p->saved_flags = memalloc_noreclaim_save();
>   	if (p->vm->evicting)
>   		return -EBUSY;
> +	if (p->hmm_range && !amdgpu_hmm_range_valid(p->hmm_range))
> +		return -EAGAIN;
>   	return 0;
>   }
>   
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> index 263e68d29360d..8aebcfd58579b 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -1465,7 +1465,8 @@ svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
>   static int
>   svm_range_map_to_gpu(struct kfd_process_device *pdd, struct svm_range *prange,
>   		     unsigned long offset, unsigned long npages, bool readonly,
> -		     dma_addr_t *dma_addr, struct amdgpu_device *bo_adev,
> +		     dma_addr_t *dma_addr, struct amdgpu_hmm_range *hmm_range,
> +		     struct amdgpu_device *bo_adev,
>   		     struct dma_fence **fence, bool flush_tlb)
>   {
>   	struct amdgpu_device *adev = pdd->dev->adev;
> @@ -1525,7 +1526,7 @@ svm_range_map_to_gpu(struct kfd_process_device *pdd, struct svm_range *prange,
>   					gpu_start, gpu_end, pte_flags,
>   					(last_start - prange->start) << PAGE_SHIFT,
>   					bo_adev ? bo_adev->vm_manager.vram_base_offset : 0,
> -					NULL, dma_addr, &vm->last_update);
> +					NULL, dma_addr, hmm_range, &vm->last_update);
>   
>   		for (j = last_start - prange->start; j <= i; j++)
>   			dma_addr[j] |= last_domain;
> @@ -1552,7 +1553,9 @@ svm_range_map_to_gpu(struct kfd_process_device *pdd, struct svm_range *prange,
>   }
>   
>   static int
> -svm_range_map_to_gpus(struct svm_range *prange, unsigned long offset,
> +svm_range_map_to_gpus(struct svm_range *prange,
> +		      struct amdgpu_hmm_range *hmm_range,
> +		      unsigned long offset,
>   		      unsigned long npages, bool readonly,
>   		      unsigned long *bitmap, bool wait, bool flush_tlb)
>   {
> @@ -1588,7 +1591,7 @@ svm_range_map_to_gpus(struct svm_range *prange, unsigned long offset,
>   		set_bit(gpuidx, prange->bitmap_mapped);
>   
>   		r = svm_range_map_to_gpu(pdd, prange, offset, npages, readonly,
> -					 prange->dma_addr[gpuidx],
> +					 prange->dma_addr[gpuidx], hmm_range,
>   					 bo_adev, wait ? &fence : NULL,
>   					 flush_tlb);
>   		if (r)
> @@ -1862,18 +1865,6 @@ static int svm_range_validate_and_map(struct mm_struct *mm,
>   
>   		svm_range_lock(prange);
>   
> -		/* Free backing memory of hmm_range if it was initialized
> -		 * Override return value to TRY AGAIN only if prior returns
> -		 * were successful
> -		 */
> -		if (range && !amdgpu_hmm_range_valid(range) && !r) {
> -			pr_debug("hmm update the range, need validate again\n");
> -			r = -EAGAIN;
> -		}
> -
> -		/* Free the hmm range */
> -		amdgpu_hmm_range_free(range);
> -
>   		if (!r && !list_empty(&prange->child_list)) {
>   			pr_debug("range split by unmap in parallel, validate again\n");
>   			r = -EAGAIN;
> @@ -1885,11 +1876,16 @@ static int svm_range_validate_and_map(struct mm_struct *mm,
>   			if (map_start_vma <= map_last_vma) {
>   				offset = map_start_vma - prange->start;
>   				npages = map_last_vma - map_start_vma + 1;
> -				r = svm_range_map_to_gpus(prange, offset, npages, readonly,
> -							  ctx->bitmap, wait, flush_tlb);
> +				r = svm_range_map_to_gpus(prange, range, offset,
> +							  npages, readonly,
> +							  ctx->bitmap, wait,
> +							  flush_tlb);
>   			}
>   		}
>   
> +		/* Free the hmm range */
> +		amdgpu_hmm_range_free(range);
> +
>   		if (!r && next == end)
>   			prange->mapping_done = true;
>   		else

Tested-by: Honglei Huang <honghuan@amd.com>

