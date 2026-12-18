Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB39606A687
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 08:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E+nCxeW6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7EE011251C;
	Fri, 18 Dec 2026 08:29:10 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012005.outbound.protection.outlook.com
 [40.107.200.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8953610EB60;
 Fri, 18 Dec 2026 08:29:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JLh7rZ+28RK7ZaJGMFrUiaA7Juj+clVViNIyYrQPZkplr8Smoam+SZYgmA4xRswaBibtcdeUEiYathn7Wf2iT7O3B7SA5cl5VXIfG8ESKHv2OaUSIFCxVTv/NtUMtcaJDSpEV55NgTS81jGvIbY18uOhoI4RKbsXT17GwRId6KRia0Ph3GfCDIXtK3UXTlI+PEibKuNWCwkOb9rH0PwuEueUl/MSVzatRjnOaTWgmqVZfUIWEDHbGCbYYV75aV5pNhQWub4uNC1vAdmVUeJUZVylrAn+CMp4AJwmcXQJg9yPlowtM1l9DNuNxjPPLU+29NPP6mmREL+DK4tHHuKz1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EgKLRDo43AlLrkuGuJOrjbMGrlnRgIXDLISAmk2SljY=;
 b=e5KpsUX3NF+WMc4K9LKLPmjn4js5sHB4xH3blSXX83vCWzPa0Hr4XbIT5Z/7alDdxD8uBuRFWoAaV5KoStwAYT4dhGfY8DqG6ubfESPhX6s0PP3ZI7o3epx6jgAmw/XVUlTm3ewA3LU5t7dMAWKsIc3gwiR+fd8Ava0JwTuCpV50vdqYerGd7+nH/Xv12bc8N3PVx9KpI0Ju4i/DKcsf8TtI3rXcCDtHeXh29Kb/a1wCu92n7k3kS1BQRDOuSZEg8JLye3gjm55lBD9DpDaosb5cmBvTMdOd2qOhNSQkXK5hESQ+EUIjy6rbi0Lbg++GkasqEPizZugTPn5zgh6vfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EgKLRDo43AlLrkuGuJOrjbMGrlnRgIXDLISAmk2SljY=;
 b=E+nCxeW6yTBKCD9ihfnrWM2oQ49z49lnbUYPt28svGfEe32EOfsq+kJ93ovFcI/8i+QQhmowDbz8E8pQy5XMdFqI0F8V2EU3uwljDmQMxj9N6Vjrq92B7vThVOcSX76VoqAcfTeo+QFn1PrcEz/p4dZmMaqjLZ4iGLjTruqCdXs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SN7PR12MB7225.namprd12.prod.outlook.com (2603:10b6:806:2a8::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 08:29:01 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 08:29:01 +0000
Message-ID: <ee0c099f-a75b-4a78-b3d1-28559e64b957@amd.com>
Date: Fri, 18 Dec 2026 09:28:57 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: keep GTT-fallback per-VM BOs on evicted list
To: Kyle Bowers <kyle@eski.dev>, Alex Deucher <alexander.deucher@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261217-amdgpu-vm-gtt-fallback-v1-1-14dad87f7155@eski.dev>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217-amdgpu-vm-gtt-fallback-v1-1-14dad87f7155@eski.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0443.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::17) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SN7PR12MB7225:EE_
X-MS-Office365-Filtering-Correlation-Id: 8616c95f-b4b6-447f-e6b8-08df5ce0f7c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|11063799006|56012099006|3023799007|22082099003|18002099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261009221227099003|261026121527099003|261022113327099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: MqQU+aguXyw/FJrtzt1zFJNfYqmkoV/DrwtwQv5iGP6gT55VANkNww1C5hjxiAyz01Nz9Z/sThAoVRmzeedyY+zUzrXpvnr5m8lS7IODG4tYUV3Y9jd8UHRW9QcyApCVDkMJiaLnXj2Ft8Twkf1JeZtcdfdgZ3eqqsacNR7NvE9p7wcMxMKa2mtKNjphVRWMt7CwGuDZJ+tmT/4yLJdHsmUGSUBfkoWzAauv2EG8/SiUnif4d/skmZ5YkItfsNvdzgtOFxjviVSJ12a52Ga1/oQnUy+0fq1wcWWg8sCJFxKlzcR1XWYfMtqjA4QOhJjP/8bcbW2mHOqZKNfVEVOn9R3oI5u9i/MkVWxAYZuxvQky2JjjEEckH59Z4bJKVIyRkDJhid0cYX9+mvm/NgHdfLhqOzkyfuh9NsfqRsIXKiV5cbBhLgsHO/BRmjjnRSCpo7MFLAL3ANAaeTPhy2mL5FS8G8xcVsuS+ksPnSNECItxmHTmIUV4a040l7T143DleWnOjR/omXBrslwnSNUvNuwl3vJhF1gfBhIGia0PAQHdqQhVmk6DDC67GAivONHtOJdPTqnJZbKKNCvCmMZPYpLvIsKljJ5DXwXqk92QAFYkIOLqKHof5dYYi05TnZD03+VVAYMYBX0gTroTkhz5Lh7tluk9Lfy2TDFe6c6T5lE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261009221227099003)(261026121527099003)(261022113327099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UUN2ZnNXdWd3SVNYZVdFVDNUYUhuaFRXNmFmOWxBeUFBOXd2Ym1mUTBLNm1U?=
 =?utf-8?B?SitENWxQQ1JoMUpBZEFZbk40K0Ryd3dCSTNxemlJZFpkYjczVUJBTkRvbnJX?=
 =?utf-8?B?ZEFaWWU1V0xHZ0UxOU9kWXduZGhrM0gwL3lObXVPM05HVHhHSzFvZ0U4WmRH?=
 =?utf-8?B?d2srcXhJOC9PNHFqVGVCeGZmZ2o1OFFjZHE2eU1MeDhzVFBRL0NTeGVqY2lD?=
 =?utf-8?B?Q2dXRTM0Nm5NWFEycXRqc01zZHRWdElieEZobWVLSG9mc1hPVnNLOVJzL1RM?=
 =?utf-8?B?ZUl2UElQYVVxa1lzZkFLMnFDTWFJcCtvVDR6RFgrNXA0NEhseE91TWtlUEUx?=
 =?utf-8?B?RDRXZ1dsTWJ3RmF3T2xJcTQ4TFpuaHlFbmtORldlQzI4MUUvS0hYc0xQeHJw?=
 =?utf-8?B?UUdBWXUyYnpQcDRBOC9BT3YwaTU1RVFCd2pUbUJ0Tmd3QXNtMlFNaWdGS2RZ?=
 =?utf-8?B?UHF5K3NTR2s5T1R2Y1JJaDhUeEIrODVmWm1KZStIMHFMeHIvSDY2Rnluam9x?=
 =?utf-8?B?NHdqeTFlcDVWL3RXSS91dTNQemdSWVVZaVdlWTYvYkN1eHZkM0YvTTJUYm9O?=
 =?utf-8?B?M2NaSG40bk9IcUx5b1VYREVxSG90K2crNERYTDhVWXB1M0NmS0p5a1l3bjQ2?=
 =?utf-8?B?Yk5zeW04bTk1T2VtblBsc3hSR1Z2OUswaXJqaHFkMmVFT0tJNVUra0FIR0ZJ?=
 =?utf-8?B?bHkzTlIvdHJWK05uQUVkbnlXTksvR3BBYkE0cTBhRXRmSUQ4TWZYQVlrdkx1?=
 =?utf-8?B?WnJWQTd2NG8wRUNEU3pJbDNpV0hmcXhGcGdud2xqQlJ2ZUdPczlkZXRpYUZ2?=
 =?utf-8?B?QTFrVDFzRjR0eURRaWJ2bC8vWE12R1R5MEt5VllCb2FWUXJvVVlOVWpDSE1a?=
 =?utf-8?B?WWg0ZTc5cG5sMXFDQTVVSTkxL2lBbUdPY2ZLTmhSOUJuRGw2K0hUQ25mekE0?=
 =?utf-8?B?WG1mNk1SWE8xTmtaTXpBN3dySjM1bTM2Rm8xOVNEaDhnbU43a2g3V3h0emp2?=
 =?utf-8?B?aENqL2ZTd290eHdPcFVERnRRTVpmZnVSQTFsSG85bWp0aHBhYVR3RWd5RXds?=
 =?utf-8?B?WjBYMkhwb2NnaFl4dGFheXE4VmdPZDNYNjF0bTZPOVR4NG1UeDVEUXRRYWky?=
 =?utf-8?B?RlY3K1FDMnlLVld6REx1aXA2QWR6bTJGcjJMMFU2RWhrcTFoUlFrQkRuN3ht?=
 =?utf-8?B?QnNJSlFiNUJvWmZWMngwUVFmSmhWanJpZUtkTzRpM0M5ZHdhVjdwZm9vKzl6?=
 =?utf-8?B?dGtiZG5VUllVWTl3eThGeXgyT1k2T3B2OXZseklsNWZpaDhaM2U3Vk1RM2NM?=
 =?utf-8?B?M0FQR2VpUmNNK3ROVlhwcTBhRkpDcDBCR0FXRkFFS3VYd3dabWRFaUtDczdi?=
 =?utf-8?B?clFqcWtkNzhrYkJNanVidXIxT1hObzF0V1lPY3pFcFArMGJVS05hRnlHNTR0?=
 =?utf-8?B?VzRaYmZxMGp0OENxdHZPUjJPR2cxdDA4clZuVFFRd09FbDFCWFNGLzQyakla?=
 =?utf-8?B?aVlWbEV6SEtxZnRkV0g2bmFQRkw3bmt5eFpBVFlLNy9kOHRCcnM5KzBMZzFk?=
 =?utf-8?B?OVZGZm9WQld1Ukk2aVROOUFTRkFRSkpnVTVScEROSEdHaGNaYXU0RzJBLzRN?=
 =?utf-8?B?UUNXTDB5NjErUTFDMG8yRzRmVTEzY3c5eEcrNk9YZSs1KzhtZ3lqRFJpTXhN?=
 =?utf-8?B?Smg2b25WVzZody96NjgwL2p0NUN4bWkxZGRhYmhvN2lNWDZqZUxPTnhIVm5M?=
 =?utf-8?B?ellWSWJFRWVMWnJ2WGZseGI3T0ZOc25SeThHY251WDdDVnIwQ3JFU2owekYx?=
 =?utf-8?B?bGxHTytZTnFERjRoMUdOa1g3d0thOEZCdjhxeU5uWUtiMkFMcFVHNWFUbU9Y?=
 =?utf-8?B?SUlFZkFVNmx2VEtvRXZ6UEpnMmVOOEZNcEVoV3RIREdESDlHQ1ZvOHR6QXJ2?=
 =?utf-8?B?ZE1SUFhWMDJpdGllTTlBYnlkSncxOWN1RzhmaVRCMHJkNEVtYVBuVnZCYVRu?=
 =?utf-8?B?VXNWT0l4RTlVYjF2Wmk1QUg2eVN6am1udER4bFpYTklCSEZhdWM5MFFodUho?=
 =?utf-8?B?eDMxZDMrdi8yZm1FK0FCdDRhSXR6SnFGQ2J1V0xzdWpJalNmb3gxMnh3Y1Vo?=
 =?utf-8?B?d1ZPbkEvUzNPMU90MEpLKzB3Y2xZOUxQQ0FyZnZCdlNxZ29rUVROaW8rUkNn?=
 =?utf-8?B?NDAwTFIxUkpRclVYb3ZjUlVvUC96RnZnSm1lWXNpeDZKNXdvcVpqbVZmQ2xC?=
 =?utf-8?B?aTFGUkcyV0U5YURwLzAyY3F5d0YwZGIvb1ZOZkZ5YXFrTnlncUZ0alpLb3RM?=
 =?utf-8?Q?NoBIqtJViw92DULct0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8616c95f-b4b6-447f-e6b8-08df5ce0f7c2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:29:01.1237 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NCIZ9cH07zRbS/OKKURwlrZjv5bDyXZgHS5SCrzRitq/30tLDfsltnCIP58VyGI9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7225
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 17:56, Kyle Bowers wrote:
> On discrete GPUs, GTT is only a fallback for VRAM|GTT BOs. New
> allocations may spill to GTT under VRAM pressure, while existing BOs
> mark GTT with TTM_PL_FLAG_FALLBACK in amdgpu_bo_placement_from_domain()
> so later validations move them back to VRAM.
> 
> amdgpu_vm_bo_base_init() and amdgpu_vm_bo_update() test
> bo->preferred_domains against amdgpu_mem_type_to_domain() of the current
> resource, which is non-zero for a VRAM|GTT BO residing in GTT. For
> per-VM BOs (AMDGPU_GEM_CREATE_VM_ALWAYS_VALID), that places the BO on
> vm->always_valid.needs_update at init and vm->always_valid.idle after
> page-table updates instead of vm->always_valid.evicted. Because per-VM
> BOs are omitted from submission BO lists and are only re-validated from
> vm->always_valid.evicted by amdgpu_vm_validate(), they stay in GTT until
> the process exits.
> 
> Add amdgpu_vm_bo_in_preferred_domain() to treat GTT as a fallback when
> VRAM is also preferred on discrete GPUs, keeping GTT-resident VRAM|GTT
> per-VM BOs on vm->always_valid.evicted until they can move to VRAM.

Always valid BOs intentionally doesn't move back to VRAM because that causes to much overhead on each CS when there is VRAM pressure.

So that here is not a bug but completely intentional behavior.

Regards,
Christian.

> 
> Fixes: 216c1282dde3 ("drm/amdgpu: use GTT only as fallback for VRAM|GTT")
> Signed-off-by: Kyle Bowers <kyle@eski.dev>
> ---
> Per Documentation/process/generated-content.rst, diagnosis, this patch,
> and a standalone Vulkan reproducer were developed with local open-weight
> models and an LLM coding assistant. The resulting patch was reviewed and
> tested on Radeon AI PRO R9700 (gfx1201, Linux 7.0, Mesa RADV).
> 
> Testing used two 256 MiB RADV device-local, host-visible buffers
> (VRAM|GTT with AMDGPU_GEM_CREATE_VM_ALWAYS_VALID) under 31.7 GiB of
> competing VRAM load across allocation-time GTT spill, runtime-PM
> suspend/resume, and manual VRAM eviction via debugfs amdgpu_evict_vram.
> Without this patch, debugfs amdgpu_vm_info listed both GTT-resident BOs
> under Idle BOs, freeing VRAM moved 0 bytes on subsequent submissions,
> and vkCmdCopyBuffer device-copy throughput stayed at 25.6 GB/s. With
> this patch, both BOs remained under Evicted BOs while in GTT (0 bytes
> moved across 10 submissions while VRAM stayed full), migrated 512 MiB to
> VRAM on the first submission after freeing VRAM (restoring 598 GB/s
> device-copy throughput), and then moved to Idle BOs.
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 34 +++++++++++++++++++++++++++++-----
>  1 file changed, 29 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 592a018598ba..0321b00a71e3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -389,6 +389,33 @@ void amdgpu_vm_update_stats(struct amdgpu_vm_bo_base *base,
>         spin_unlock(&vm->stats_lock);
>  }
> 
> +/**
> + * amdgpu_vm_bo_in_preferred_domain - check if BO is in a preferred domain
> + * @bo: BO to check
> + *
> + * On discrete GPUs, GTT is only a fallback when VRAM is also preferred
> + * (see amdgpu_bo_placement_from_domain()), so a GTT-resident VRAM|GTT BO
> + * is not in a preferred domain.
> + *
> + * Return: true if @bo is in a preferred domain, false otherwise.
> + */
> +static bool amdgpu_vm_bo_in_preferred_domain(struct amdgpu_bo *bo)
> +{
> +       struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
> +       u32 domain;
> +
> +       if (!bo->tbo.resource)
> +               return false;
> +
> +       domain = amdgpu_mem_type_to_domain(bo->tbo.resource->mem_type);
> +       if (!(adev->flags & AMD_IS_APU) &&
> +           (bo->preferred_domains & AMDGPU_GEM_DOMAIN_VRAM) &&
> +           domain == AMDGPU_GEM_DOMAIN_GTT)
> +               return false;
> +
> +       return (bo->preferred_domains & domain) != 0;
> +}
> +
>  /**
>   * amdgpu_vm_bo_base_init - Adds bo to the list of bos associated with the vm
>   *
> @@ -430,8 +457,7 @@ void amdgpu_vm_bo_base_init(struct amdgpu_vm_bo_base *base,
>          * When a per VM isn't in the desired domain put it into the evicted
>          * state to make sure that it gets validated on the next best occasion.
>          */
> -       if (bo->preferred_domains &
> -           amdgpu_mem_type_to_domain(bo->tbo.resource->mem_type))
> +       if (amdgpu_vm_bo_in_preferred_domain(bo))
>                 amdgpu_vm_bo_needs_update(base);
>         else
>                 amdgpu_vm_bo_evicted(base);
> @@ -1459,9 +1485,7 @@ int amdgpu_vm_bo_update(struct amdgpu_device *adev, struct amdgpu_bo_va *bo_va,
>          * next command submission.
>          */
>         if (amdgpu_vm_is_bo_always_valid(vm, bo)) {
> -               if (bo->tbo.resource &&
> -                   !(bo->preferred_domains &
> -                     amdgpu_mem_type_to_domain(bo->tbo.resource->mem_type)))
> +               if (bo->tbo.resource && !amdgpu_vm_bo_in_preferred_domain(bo))
>                         amdgpu_vm_bo_evicted(&bo_va->base);
>                 else
>                         amdgpu_vm_bo_idle(&bo_va->base);
> 
> ---
> base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
> change-id: 20261217-amdgpu-vm-gtt-fallback-f24bca9bd7aa
> 
> Best regards,
> --
> Kyle Bowers <kyle@eski.dev>
> 

