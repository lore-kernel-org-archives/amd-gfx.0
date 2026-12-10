Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB7A606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4+PtSKTR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C129410EDA5;
	Thu, 10 Dec 2026 19:35:30 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010066.outbound.protection.outlook.com
 [40.93.198.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7622510EDA5
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:35:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UEgKKGw9wCUcvP6Fjgj0auML8cHFyy5uYDtGV6OzOh5nSuicUogSdq+l/OZSZ29IgCzUGY5ZA4xsGeiZxUCal3WaBiOmmxfH78keZ7Cu6FNe31CXHb8J3MzH9Y5GNN/zKfKKyRqn1rmJUlgH8CrUsTlFUfqWBrtyKhesMMO32h2pl0LPlbLsuCyTcvz44PD6msckOAqC/8h3omQ2+WDj1+68YUkfwhYjBUJXsE0zYr4OUpr5Z/bbchBL2YPcjlhUFJIaeWWmxWGriPzFqhCxqeD7DGvoVKinC5LPNOvKN3NliYps4bVJF9ZSxc5mq+gHKRZeYUMP0oENvnYrH8dwvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YgNLVWliu5T8dozYBtdEBXCViOLg7ulc7SfMof01yo4=;
 b=lO75cx138wKDGq+zP9OfSQVYUBuFzwccdDV4v8SmDrFPUvXCSan1UAaCQb+DSopQXWK8DWHUVhlwrltEODP/ds+OYGuu1esZ3AOVuWI/jrLJZHb7ALwC44ya0OuCbmREEga9e9wfR0REYkiLvrp6l8fVxq1DuOeZzeKz+bxwuZQT2Y0xgHvNhVHQSJjSWsluteTjtQA+MfVOkvgJ+6pmW7Y9moCId0TbLaBQw0/T561kIOkm0ZXpj7DbFce0szU4jRIPokTbb8ffX3XKvL1UyPOChEB/bML5KlxRz+lxqOdb0g+2g5GWbtrlByd3C8dTnhCJpqPO2EFwqeMZLBIsDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YgNLVWliu5T8dozYBtdEBXCViOLg7ulc7SfMof01yo4=;
 b=4+PtSKTRCDGOgXrDH7uzbqMJjD6ijERaN1p53cyWKaWlD5AX0apcRmAyWBdF/XDzetuvsMKBT5DpvTvMYmwntnhu4ukgUIQs8Ye/VgRD63OyujPd4IXDx91TFeCDGxW1RIKb8SwZcaY2ahOCTnQ20mz23GFupRqJmztC4/cVZSc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::99a) by SA1PR12MB6917.namprd12.prod.outlook.com
 (2603:10b6:806:24c::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 19:35:13 +0000
Received: from SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
 ([fe80::a45b:993e:c89b:caa]) by SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
 ([fe80::a45b:993e:c89b:caa%8]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:35:13 +0000
Message-ID: <fbf17924-4688-4bb2-9a98-34309b01753d@amd.com>
Date: Thu, 10 Dec 2026 14:35:11 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/4] drm/amdgpu: defer amdgpu_vm_pt_clear() to
 validation
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: amd-gfx@lists.freedesktop.org
Cc: christian.koenig@amd.com, alexander.deucher@amd.com
References: <20261209223826.279139-1-shahyan.soltani@amd.com>
 <20261209223826.279139-4-shahyan.soltani@amd.com>
Content-Language: en-US
In-Reply-To: <20261209223826.279139-4-shahyan.soltani@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0253.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10f::6) To SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::99a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PPF7B9E98CB6:EE_|SA1PR12MB6917:EE_
X-MS-Office365-Filtering-Correlation-Id: e333c911-61ce-4951-797d-08df56f4b5b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|18002099003|56012099006|6133799003|22082099003|261022075727099003|261021123027099003|261021121427099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: DL2F7Uwmd0b3ANBfGtrsbNa8gLIxJuDarl1m6als8AnlTsXwE/xYI/XPnN9jHn1bc5VtoYgGIdK4Cnuw7Je/3TC0kHH0503nGlsLBlLIG2m/sHbeaTBBpqnlWc7XTvILrNyXCEKU1HMd2GLKmm3qkXAOEQ82XS2kMhb1kX4rg7lawrsZNrlXAQ47ih64eMJ7r+Onp78Dlvdyg6myLcO9Doa473KIgh+C0IXQAcNvMrz9WQUcyjTk034o7e+fq3DubVhILd31uOl8m3rrgznVAHZX8Er4oxIqypdiMMz1RULJQp3Gv1N3wNF3LBEwyujPn8mXw7AiOQK0cBU4BFXFX1cEYW8yBaie+KkhNrIJrUQVTXf6dgrQc27j2Do6kqLq9YgrmRCMwFS4kL7LEHRGVaxmOfHTEEcb7I/wleBEZ8KRMpxIfwrmsw41j/vPvfTYnLI9Diy8NZLQ4AM2kxfAgmwCdmP+IMCWZ2ZXK/ASCdyF3IMyHrACnuQ9UVgRnzUUH8xXGRBBiAGZmKAyiaucTDPC1syCUgT4ku2gX5TDzp/IF9sTXrlc2ss8FX9xJfBiIrenRNYILpUQRKbgYmn3fr95WEiJcWvavvwvWDBIsI8uZKhzror8EWLSQQG6YgZjy/KdxnKhtqrrot6bx4/kVV3fpWu/B/yQdiJPhE1Pb24=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ5PPF7B9E98CB6.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(18002099003)(56012099006)(6133799003)(22082099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SUxuQWZzRzVQeThwVUZjK3p0MlJ1UmVvYXpvOFFncFAxLzV2c05rbWllQXVO?=
 =?utf-8?B?aEV0TWZlRGtkcS9zMTkySWlRYXdsZHpLcEhxT0p3MEpDRGZVSFhNUmpHWWlH?=
 =?utf-8?B?aWNuK3UzaC9Ub1RFeVZUWlVZRkFZRWVpLzM1eEtYc3lMTFE0REJPY2tHOVZr?=
 =?utf-8?B?cUJ2dW91MU9DZFhKNndJWU1vM3ZSbFJvS2h4S21xbm4xdk1uNUVjT1ZyZUk0?=
 =?utf-8?B?bzB0SDFpNnlrTUtoWWR0bmNoU0ZUTnVjdm1XVnZvczhMWUUrc2dSYnJRNkZi?=
 =?utf-8?B?S0hHQUtaYTNEanQxNGd4UE52VW9JNUFFdHh3K3BLdnBXWFBCYWN5Q3gwQ016?=
 =?utf-8?B?V3N4T0EvakM1MTBRUGpJNVN1UDB1ZGZKSHpnM2hNdW9ydE9VL2lzaTFxK3RV?=
 =?utf-8?B?UlpmNHdKbzhPd1VkZTFjb2IxdFh5b3R2UTg4ZDZVeGtCc2lCVVdLUEJ3V3Y2?=
 =?utf-8?B?N2xDWFVOYmNGcEdnVi9FSzFxei8rOUZJdmFPTnB3UTA0OTZGM0ZDaWh0SFdM?=
 =?utf-8?B?OTJYT1lNY0NDNmxlbFpSUmxHRWh5NW8wRkdYY0VyTTFuT3U3RmlxSUl3WmVz?=
 =?utf-8?B?WTZZN2NuTkNDL3RhSXhuMVExZXVPeVhHa1pSbTFjOEZTcldBQW5teThnM3JF?=
 =?utf-8?B?czViSnVMT0pTRUFhWTlpUUlCblU4Mjh2Z0tZWDVSOFZDNVV2Vmw0d05jMFBx?=
 =?utf-8?B?cW1ZRnlTN05lRk1BSTNlaWtmNk5jVDcyVmZzais1WEl1MCt4OC8xM20xUnVl?=
 =?utf-8?B?ckFTNnNoNFdBZ3Z6ZjMwSnZIUkk4VzF4R0ZscXkwcXp5eHlBOHJzdEQ1VjBR?=
 =?utf-8?B?enMzVTZ1T3NiSHFSemlnVEoyUkJFZEJFSmdhSGQrc1lRYmVvd081YXZHaXd2?=
 =?utf-8?B?YjlZbFZFaWZjaC9SVkx6WUY2WFo5dm50WU12S2JiQlRIOGh4Q1lNS2o4dzZI?=
 =?utf-8?B?VFNwNk9LTnVWRFRNNjhzLzF4UElYQkxqbStFWlBYM0FCMUNoYkptYkc1NWo4?=
 =?utf-8?B?NGQ1V2wyeTVkSFlkc2xmZ2FBYlplNDg2U3A2aXhPOFhGbEZ4T1Y4U04rZDhu?=
 =?utf-8?B?WXI4dzRkYXp2dTBXTjhrR0hrcnJXbm9YSWV6RGF4V2NmWURVOEZTTytFSDhz?=
 =?utf-8?B?ajFkZmZrY0g4RVNRMjVFaHNoSnBrRE9UenhHbjVVUkZlVzVmVUh1c1NkVnRo?=
 =?utf-8?B?ZFlzazFZYXU3Y2RhclpXQW80eXdRK1A2V2haaEN5azM1K0x2MlprS29FMXQy?=
 =?utf-8?B?ZXEwbVVrR1krZkZIemNTK3ovemZEdmZmTUxmaWNFM3RhczRlUm1Mcy9vL3Z6?=
 =?utf-8?B?eGtWZ05XMEp4eGZuNnZIZkRxQk0xaDF2a0dWOVIvYnFuNU9xY0ZLRzIrTTUy?=
 =?utf-8?B?WU95Y0FYTnhCN1NYaWRQTkFoSGV5ZE5Ddm1kMG5rTjIwRjZCTlcza1QreWpw?=
 =?utf-8?B?WURLOC9OcDI0Nmp4b1VBQnYyRHQ5QkhVMFE5KzNjLzBvZVpzSDFnSlF4Unp2?=
 =?utf-8?B?OW53YXBlWS9rNFo0SkMyQ2dBNzZFbDVzbyticldNMHMyZnpQU2gycVVaRU13?=
 =?utf-8?B?Qk1NR25VRHI0QlZOL3YrbTBTRitvOGIvVVFWdGdKVW9hazVGZ09IVENOd1Av?=
 =?utf-8?B?Ym0wcWVwRzMxenRlblRVUnRDZ05NYVV3QzhWbzN0U0R3RzJFRlNTL2R0QjBH?=
 =?utf-8?B?NXdISWFjZzVZUit0VVFRc2dON1lYWU1xZ0VsTCtQdk5WQ0RoY2pQRHhqZnZO?=
 =?utf-8?B?a3dxVzhybmV5ZTJuRXpzQUhVVXpMUXBLWk5YTkZFTTFMWkRIY3dLY3hzbnJZ?=
 =?utf-8?B?MkFuUVVOazBpMGx0ekVDV3lFMlEyd0YrYkk5VjZBZmx1SHgvdm15eDBwd3Ay?=
 =?utf-8?B?Vk5wN2tCTEd2RklETVRZdysvYTkxbmY2bzc3SzlXOGJKNkFaeStvbDNDNUpZ?=
 =?utf-8?B?R0s3WlEyWldDNXdRcFJ3dXFqQjZINlllR0dLQ0FxVnBFQTNLa1lBc0JGamhJ?=
 =?utf-8?B?cDkzR2hhV3M0Y1ArYkU2YkdFZXlWRC9veGZ4YU9KcVh1czRGellvZ3ZMOWFC?=
 =?utf-8?B?SzVMc3lNUi9Ob1hqZGs4WFZ2Vllnaytzcm02SWMrMDg4L3RwV0tOcWtIU1Vi?=
 =?utf-8?B?ZnhISXBNOEd6NG1TWmJHMS9YVThwT012eDRxaU13K0M5WEdQY0hRWFY2TENn?=
 =?utf-8?B?RStsb2podnRwaDF2T1VOYkU4Y2tUOS9BRytVV3JPVXNDQXk2dE9MUWpOVEdi?=
 =?utf-8?B?czlzS3Npem1zRjMzQVhMZXp4Z3RqSG5pSmMwdWtHOHp1bmNyV0ZMUER2Z1A0?=
 =?utf-8?B?ZTVML1RLWDVDV2kxTzBDdFlZeEhmck5oaVd0MXZlRnZPS2I2UDFOZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e333c911-61ce-4951-797d-08df56f4b5b4
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:35:13.2340 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J1RPw0bEO6sa/B/yuFq+c6OwJt4URWPW7OIJa2geG9TjmB9F9zi0+9nbdLD3ntgcMOZbq8jxutkV2ni1PU1CIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6917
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

On 12/9/26 5:38 PM, Shahyan Soltani wrote:
> Currently amdgpu_vm_pt_clear() is called at open time in
> amdgpu_vm_init(). It submits an SDMA job, which needs the GPU to be
> awake and adds complications when it comes to preventing the GPU from
> resuming when direct hardware access isn't required. Instead,
> amdgpu_vm_pt_clear() can be moved out of amdgpu_vm_init() to run later
> on when it's required, such as when amdgpu_vm_validate() is called.
> 
> Introduce delayed virtual memory hardware initialization by changing the
> vm->generation assignment on amdgpu_vm_init() to ~0ULL. By setting
> vm->generation to this value, it will force a mismatch to occur on init,
> processing the amdgpu_vm_validate() logic, and clearing the root PT much
> later on in the stack.
> 
> Set the initial domain of vm->root.bo to 0, this will allow all contents
> of the root PT to exist in system memory without requiring the GPU to be
> active. The vm->root.bo is then put on the evicted list, which will then
> migrate the PT to its preferred/allowed domain at the best possible
> time (usually through amdgpu_vm_validate() on the CS path).
> 
> Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c    |  5 +----
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c | 18 ++++++++++++++++--
>   2 files changed, 17 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 592a018598ba..6e29ac33220a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -2693,6 +2693,7 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   
>   	vm->is_compute_context = false;
>   	vm->need_tlb_fence = amdgpu_userq_enabled(&adev->ddev);
> +	vm->generation = ~0ULL;
>


Please ignore this patch, it looks like I didn't rebase it properly and 
it kept the "vm->generation = amdgpu_vm_generation(adev, NULL);" instead 
of removing it.

Thanks,
Shahyan
>   	vm->use_cpu_for_update = !!(adev->vm_manager.vm_update_mode &
>   				    AMDGPU_VM_USE_CPU_FOR_GFX);
> @@ -2735,10 +2736,6 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	if (r)
>   		goto error_free_root;
>   
> -	r = amdgpu_vm_pt_clear(adev, vm, root, false);
> -	if (r)
> -		goto error_free_root;
> -
>   	r = amdgpu_vm_create_task_info(vm);
>   	if (r)
>   		dev_dbg(adev->dev, "Failed to create task info for VM\n");
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index 3e6f6d7f6434..7a5e7553fce7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -453,6 +453,7 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   {
>   	struct amdgpu_bo_param bp;
>   	unsigned int num_entries;
> +	u32 set_domain;
>   	int r;
>   
>   	memset(&bp, 0, sizeof(bp));
> @@ -461,9 +462,14 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	bp.byte_align = AMDGPU_GPU_PAGE_SIZE;
>   
>   	if (!adev->gmc.is_app_apu)
> -		bp.domain = AMDGPU_GEM_DOMAIN_VRAM;
> +		set_domain = AMDGPU_GEM_DOMAIN_VRAM;
>   	else
> -		bp.domain = AMDGPU_GEM_DOMAIN_GTT;
> +		set_domain = AMDGPU_GEM_DOMAIN_GTT;
> +
> +	/* If vm->root.bo is not assigned, set the conditions to initialize the
> +	 * root PT within system memory
> +	 */
> +	bp.domain = (!vm->root.bo) ? 0 : set_domain;
>   
>   	bp.domain = amdgpu_bo_get_preferred_domain(adev, bp.domain);
>   	bp.flags = AMDGPU_GEM_CREATE_VRAM_CONTIGUOUS |
> @@ -490,6 +496,14 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	if (r)
>   		return r;
>   
> +	/* Set the root PTs preferred/allowed domains to its intended type,
> +	 * preparing it for eviction and validation
> +	 */
> +	if (!vm->root.bo) {
> +		(*vmbo)->bo.preferred_domains = set_domain;
> +		(*vmbo)->bo.allowed_domains = set_domain;
> +	}
> +
>   	/* Assumes that reservation is shared with the VM root and that the
>   	 * reservation is locked
>   	 */

