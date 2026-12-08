Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384DE606A689
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 15:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0cX2rTYS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D37E010E763;
	Tue,  8 Dec 2026 15:02:13 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010007.outbound.protection.outlook.com [52.101.56.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE5CE10E763
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 15:02:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WCqbp+utXksL1ZSMQiXvGUEg3LaryBh84P3ZvYKbYCxcvbY5ldf4lYUcD8I7o2RuaYv5n2e13oUhhZ9gyP8tN6pcGEHt41lOc0hHlNbajpdSSZ4FjreeggOiE9T2XlGto8nEZbFIWHHFEjNBvh1xiMKUT6tLFDoVOr9CSXAImlU7PlIt4SJuhDGi6m+yTcnbfE+CzD9BvVbt3vHM7/RTGXEQUtkYT0UXVmrzbmjwAIXotmNOqyg6/yI8YifRSqeAT8tptYrtXD1GhDCMIWV6aB70xOEGdoCPpBsEH5qTskxB/zFPnyYgzMEf8gRrCMRHstiCCkufeiBwYkBb7oivVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMaOx/ktHDRccULrzHMT8YZH/A342/Wv0EDPeOe3jGk=;
 b=kLWbLsEz/3x1X+PO0Y3XxOfb5aDBY/3+I77ckL4ERPrA9oopwYGUY0gnZuWHyXUORFiAx1LNhvqEgwITOE9XQiQSQ7VGDSV0LZ+Ef3lYUQkUhUBwUFNoHosOGCoRVHMjzimpm2ytmMJtBJCpB9qqIKFbTHNjlZLFU30LbzWY9tbRczvRvp9c4/5dbw3o7HB/2Wn/PcKon+lzGMcA0l1d9oD3YLEv+h2kDnzSjzynC3C+Se2lqNxheLX7l4Pgv6tYrwzYgUC1Aicck/WUIjyiPd6TQuOvPV3HU+hfN2i9vuuoxSGhopS3IvdBdLrkWJIMf66QbM/OXNrv932pTijFiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QMaOx/ktHDRccULrzHMT8YZH/A342/Wv0EDPeOe3jGk=;
 b=0cX2rTYSJYJ+nkDxVT5QrrZA4rk9NAot7qoX+k1/HUFOI+vISlvcnaZMOZchzlqom45e/bPD3JdJLF79EpTpsHLvax7zWxeZsk+gBrpCzI5b1qKtp791SIrwSVnI0pp/dsfUwjxQasuNfD8H+9aoIHmVqdB6gBxLJroC3ueq1eA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by SJ0PR12MB6941.namprd12.prod.outlook.com (2603:10b6:a03:448::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:02:00 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:02:00 +0000
Message-ID: <73634832-0601-4372-925e-f247f7a9fdcd@amd.com>
Date: Tue, 8 Dec 2026 20:31:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/amdgpu: fix NULL dereference in mem_ecc_supported
 without VBIOS
To: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: "Deucher, Alexander" <Alexander.Deucher@amd.com>,
 "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Zhang, Hawking" <Hawking.Zhang@amd.com>,
 "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>,
 "Averineni, Sai Ankith" <SaiAnkith.Averineni@amd.com>
References: <d36ca8165b74713094655d790571baaa9b64159f.1796707799.git.praneeth.vallem@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <d36ca8165b74713094655d790571baaa9b64159f.1796707799.git.praneeth.vallem@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0010.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::12) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|SJ0PR12MB6941:EE_
X-MS-Office365-Filtering-Correlation-Id: bcd13905-0bba-474e-0ebf-08df553c35e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info: TC79kRbBYKWT2nwTlVESeIyBsdyIhEj61Kog9zgAKe1bAv//VpUMRyqAiHI204c8nNCGX4L1mjEzOVrl/6rh1lO8aU1N9Bmmbrc6mlKJ10WLwSxKuff9p/geKjmQPEaxzQ6eYF0Q6GQP2qRXUf8aDoYbpQvEgZ1frYg97LFfyrEMcMozR5Ijna3rpPE5YW9IzP7Ip7h6JHw6F1v+Jefk0w3GK8zaCfQMP8SR8d2Z5XV7522xOtjicI+ZCF+B49vR7dDjQ4QrsBYeRIn2oAq614kD1HLheoaaKUDB7h12Vu5abbHYGg0fveXYM2axgjkYhPcDRixMOsJDa0zXA3jLqcLuBPbZObv8gYkD6/3SPDSgMZgjZt4RBWpBFoBaPVpVmKki9AWWkmz4XnVj6pN/gGd4fxl9iZ4nK+wT7/HcrAHj+8VQN3OcOjUCvbjepx9Z/1KIalFJt3mSumqLClX3bKwx0R4uGvPF9jSAVQk9tm+FbuMWpgx8C5k2viwsLuMDN5z5wX5A1y1lPpt1ZJqWKfG3ttiEnH6e1Sqt2Nz8MI695VruqqI82QTznoxJRejCqg1Hk6JJB7MqQFEiLO4LpBNVi208Uwf9NKfZuVNpxdhfCkznGTIRG/lx0AHJeSxhSQE/Ql6dWiDaRE9tfcPI3qgstz586a+7Xxz/3jTGmDI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261009221227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R2FzM3Fzek1vc1Y3Z2ZSRVhaa3U4Kyt4TlJFcFMyS0hHZitVS0pSWDNYbzQ2?=
 =?utf-8?B?WGxPajJtMVkvaUtaek5sbnpMZHhYSnQzR3Rnd0E4ZFcwZ3llNnl3eEZhOE1o?=
 =?utf-8?B?a2V6QXFtR3dmbTlaZ0NCdkVLbTBuQXRDT0xMcnl4MkVuNlF5SE1uN3lvT0hT?=
 =?utf-8?B?YlZZQWNKbTdLc1FvN082dGxtQW1xZkF3ei9hQnBXVDcxQ2c0dHFqNGIvcWdW?=
 =?utf-8?B?RTROTndVQTYrZVNTKzRRL3o5aEk0N1dKN2VrUUJrc3BNZWxKampVQzRFUmll?=
 =?utf-8?B?M3U2bkYwSjBvckhzWG1zckFrVXAzZzJvaXJwTXRSZE15UWFNOG5ta083Q1JK?=
 =?utf-8?B?RnpDRkJkWm9aWmszOTlPNWJ1U0N3SisxelJUMUlIVndLbE10M1RWbGNwQnlO?=
 =?utf-8?B?d21GRWh2WkUyTnNtNEVyV2dOYmVzdGxVMXNGNWx5WTZPc3VhWldCY25YNmt5?=
 =?utf-8?B?ZFJ1SnBKMjZQZ2NuOUJyV1BXa3h1YktGUWdvTFZ2RFZadVQ1c2NIUUN4SFFz?=
 =?utf-8?B?MmFiRWtJdzJ1WUNqS1A0RGhpQjU5NERpWHJPQnZxZWVGZmdXcW8ySXBjRzVy?=
 =?utf-8?B?dUZBYWcydzVhNzZqVDFsVERBTWRtTFBVVnRsTHc3dmVnN3pGSGk4VzR6R0Q5?=
 =?utf-8?B?SkxuY01xVXNzeXBneXd6RkhQSy9mRXVBL0FyTlo3QlBwdFBsSURmQVd0NWQ5?=
 =?utf-8?B?dW4zYTg3SHAwbElJNHJPRFBNVXZxaGI1MlZDTFdFU0xOcys4L0MrYnNjYlFK?=
 =?utf-8?B?VUZPeUF2VTN6UGM1WnY1eXd0MjF0THV5aS85L25kREFRRWplWVJCK1Nad29a?=
 =?utf-8?B?cEpoUDhzUlNuV2haWE8yeE10VFlKQVF5UTZGUGYvUjJBWEpZSkk1eWNPcWw0?=
 =?utf-8?B?MW5DVlVpU01IbW1RMzNyV015aWZEcitDdVFKTkhtWHc4cmNrUS9JR2oyQkpr?=
 =?utf-8?B?NXlOeFFSWTFTVXEzMFVKWmxRU0JUTGhUSkxLb3ZCc2FZQlI5ZjlLMFIxcFZt?=
 =?utf-8?B?bnpPK00xN3pXQkZWSGQyR01NSmpKVzc4ZzBydHZTRWJVaEdKK2N0a0pETk5i?=
 =?utf-8?B?cmE2M3YxbzQ4aW5PYVJXZmlITjI4YXc2dXZLSGZodVBQNnN2bUVKbDV0OUpK?=
 =?utf-8?B?MDhtZjRMOFZIVnNlcTRJMXdxR296N0dLTDBaWlJPU0tTV2h0QW9kck5TMm1F?=
 =?utf-8?B?Q1RDUiswK1RsaW1JRmRXOGk0eEIrMDNFREhOWkY5OHROdUJRdGtCNnZZekhS?=
 =?utf-8?B?VGFYRFArVEhEU01abmVTTk4rbGFHVVFsaTRJZDE1VWhYaWVEVkNQa1l6YWxn?=
 =?utf-8?B?WE5QMGg1aWRnVCtORWtjdXhzS01oSVZPYldDQmZXUTZiVVYxUGZFck1KUEVY?=
 =?utf-8?B?ZWw4OW9LTmlCOCswcGdXbUx4K3RSUTJKK1IwT0xoYnE1dzFQOGMrTEtxdTA0?=
 =?utf-8?B?R2FodVk5OEh5N1prSGdLSk5QM3RTQWwybTN2cUtrZWhlZnpXZDRpdCtyZVdn?=
 =?utf-8?B?ZGR5YSs2bldFM3paWlZ3S05PL013TlluaG94cnJDbWJQRVVIZldxU0lqb3NG?=
 =?utf-8?B?c3FYTTJERGt6a3lENFR4YUhKWHB6QlZ4Qk8vRUFwaGtwWnhydFNJcTEwNUEz?=
 =?utf-8?B?bkdudlp2NFprU1pYWE03c2dlSUwzcjVZSHJmZlo0M3NrM2lhYW9vakJTeE1i?=
 =?utf-8?B?bU9Ja2ptVWR0NU9mQVB2ZXFnOWlaTlIrNXBhQjlnTkhOckdpQ3phUTVkZjJX?=
 =?utf-8?B?cDFncVNxRHFvY1RsOEZIVE5ZTng5eEtlUkh4b0E0SStlT3pkb1pFZWRFS05L?=
 =?utf-8?B?M3JkZWJ3Yy92aWMwS2xmVlNjK2FwSktlYTNhWUZkWjNDYTFGV2pQb0VaY1A2?=
 =?utf-8?B?ZVhSNHNXM0kzVDZsemg2eGllcFNCQ29vZGw0ODU5VXN5cGlMVVdrdW1UanBa?=
 =?utf-8?B?ellsd3E3MVVkRkdTcjlMUXBMb2pTTy9mQkpHVXRVbndSdmZ2aW9wM21ROVox?=
 =?utf-8?B?V1BUOGE0YzdRbng4WXJpdUM0V3Y2Y0M0VjlUMS9kUDdFSU42SkRFQXhTL3Za?=
 =?utf-8?B?MnZCMDk2WUxYR0RVSVhWejVGUHVUekYzTHN5ZnBOaXFTazdobE95NHJDakxH?=
 =?utf-8?B?TjFVeGdJU0ZYclZ5c1htU1BwMHN1LzdWcEpHRHJuQVhEK1hoTzgyRmFLNE0x?=
 =?utf-8?B?b0V6M3ZnNWI2VFUyRXhVRDBsSWhFdGNob2NPYTlodk9lNllUVEM3ZUQ4STB6?=
 =?utf-8?B?NFNzZlRyNDZEc2lWM0tVS2xHd1I0eXVFbHk5bndDaDJzUkF5a0MySTF0bTJY?=
 =?utf-8?Q?AmCfgckscqVHi7Ggj2?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bcd13905-0bba-474e-0ebf-08df553c35e9
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:02:00.3496 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wNmsEb21GP9lXDU9ZJu0oOwbLNShql7N9Zcbd6d9IQD3OtxfAwiH21QLOpgLTkPl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6941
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 08-Dec-26 11:05 AM, Vallem, Praneeth wrote:
> From: Praneeth Vallem <praneeth.vallem@amd.com>
> 
> A multi-AID GPU in whole-GPU passthrough may come up without a VBIOS
> image (AMDGPU_VBIOS_OPTIONAL), which leaves mode_info.atom_context NULL.
> When the PSP does not report RAS capability, amdgpu_ras_check_supported()
> falls back to amdgpu_ras_query_ras_capablity_from_vbios(), which calls
> amdgpu_atomfirmware_mem_ecc_supported(). That helper passes the NULL
> atom_context to amdgpu_atom_parse_data_header() and the probe oopses:
> 
>    BUG: kernel NULL pointer dereference, address: 0000000000000020
>    RIP: 0010:amdgpu_atom_parse_data_header+0xf/0xb0 [amdgpu]
>    Call Trace:
>     amdgpu_atomfirmware_mem_ecc_supported+0x5f/0x100 [amdgpu]
>     amdgpu_ras_init+0x653/0x8f0 [amdgpu]
>     amdgpu_device_init+0x165d/0x2690 [amdgpu]
>     amdgpu_driver_load_kms+0x14/0x80 [amdgpu]
>     amdgpu_pci_probe+0x247/0x650 [amdgpu]
> 
> Return false when there is no VBIOS image, as
> amdgpu_atomfirmware_asic_init() already does for a NULL atom_context.
> 
> Fixes: cc0e91a75533 ("drm/amdgpu: Make VBIOS image read optional")
> Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>
> Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>
> Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c
> index 6d97cf355de7..a0b361443aee 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c
> @@ -654,7 +654,8 @@ int amdgpu_atomfirmware_get_vram_info(struct amdgpu_device *adev,
>   
>   /*
>    * Return true if vbios enabled ecc by default, if umc info table is available
> - * or false if ecc is not enabled or umc info table is not available
> + * or false if ecc is not enabled, umc info table is not available, or there is
> + * no vbios image at all (AMDGPU_VBIOS_OPTIONAL devices may run without one)
>    */
>   bool amdgpu_atomfirmware_mem_ecc_supported(struct amdgpu_device *adev)
>   {
> @@ -668,6 +669,9 @@ bool amdgpu_atomfirmware_mem_ecc_supported(struct amdgpu_device *adev)
>   	u32 umc_config1;
>   	adev->ras_default_ecc_enabled = false;
>   
> +	if (!mode_info->atom_context)
> +		return false;
> +

Thanks for the fix.

Please move the check to the caller side - 
amdgpu_ras_query_ras_capablity_from_vbios

This call is also invalid amdgpu_atomfirmware_sram_ecc_supported when 
vbios is not available.

Thanks,
Lijo


>   	index = get_index_into_master_table(atom_master_list_of_data_tables_v2_1,
>   			umc_info);
>   

