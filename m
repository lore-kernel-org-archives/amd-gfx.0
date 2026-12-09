Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAF3606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 04:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XV6S4+EV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F0A910EB7B;
	Wed,  9 Dec 2026 04:30:35 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013018.outbound.protection.outlook.com
 [40.107.201.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C1E110EB7B
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 04:30:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cyrXbDSisA/jaKvlwlkTQg+Y0Arg3EW/eogeqsaxj8EH0TpvOzyFPhf0Cy4z1UoIn9UF4juB4vmw9WbS8JGgsvv/AHPBqiyxjaBGJyG84CyNyrO/6lb18WEsWGadMPctf2fAaPqKdLrGQlArXpYrQTn9LkBddtuaZ6nfmv8SDUCO2eOWevM2x+xtFOI3e1DhaZFIp/v4B+tRaOOKuDotmy0TK/rIxRMVdYvk/1VRXOe4oNSvOA/YHAPahDXtVrfeKTYDFmjwzoYciPrrKVIOGRy9MwUmYR8AYZ7xgqHxx3yxzWt1BOm+oQdwRFHIfyfs7hpQVSs9QQN3MPnmQNOe5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r+VK89xrdjNQE+JAtlWIBWE4k4c+QQpIRAKcvwlQw1A=;
 b=KoHuur2vxGCDjt3DTN4wLTqYylfsDiNpD+KSRil2k3RtW1fj5Jbd1Af0M13/eBEgN05znPuMto05c1Bsfw3iFzV1oxrQNJPHVC5MLRIzH3w6g+flnpsKUS7YzXhhJd2zf6S5WC/TBCXYjSx8czrrhPh9zDzzcE0kt+GSiT/MZIrdVFk9Ren/DgWTrBGlsRXRNZwS1Qq0nnRuVNsqYt9bePsqkOg+s/x38OuloG0mES/2xeyYYCd3lHwDRSGEOWpGkoILTU6Xze4P4+NQBVj+gwEK/KmWHRYFkp2Ti9hdd9vijg3P9AnbFAQeRLB5Od16fQzhJHyvqwGDA24iV9q/1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r+VK89xrdjNQE+JAtlWIBWE4k4c+QQpIRAKcvwlQw1A=;
 b=XV6S4+EV1EGnGsD1Qq7KRkusqihtG9rCJwV/f9A+EtMXvtjRveNoxnaZAd60bYPhK+01V2MCT69eqSdUh3nlPkafE4CwDm3PT6YiyURG7UTfxUFjq6QAkqJDGSqx/48d7ieLTy+dIMPiYfwFUHZ+BkYRm4yq6BQgq4GVXhiXHeM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by PH0PR12MB8799.namprd12.prod.outlook.com (2603:10b6:510:28e::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 04:30:25 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 04:30:25 +0000
Message-ID: <b39b080e-32f4-4c20-9084-f8b0b5898684@amd.com>
Date: Wed, 9 Dec 2026 10:00:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: fix NULL dereference in mem_ecc_supported
 without VBIOS
To: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: "Deucher, Alexander" <Alexander.Deucher@amd.com>,
 "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Zhang, Hawking" <Hawking.Zhang@amd.com>,
 "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>,
 "Averineni, Sai Ankith" <SaiAnkith.Averineni@amd.com>
References: <LV2PR12MB903269E30A0A2FA7E39DA2FB7DFD552@LV2PR12MB903269.namprd12.prod.outlook.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <LV2PR12MB903269E30A0A2FA7E39DA2FB7DFD552@LV2PR12MB903269.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0289.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::11) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|PH0PR12MB8799:EE_
X-MS-Office365-Filtering-Correlation-Id: 43fc728e-006c-4b94-6853-08df55ad2550
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022115727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: eK/4OgKj4MVSU2wZRLKqpnuMo2gsVUGBCxZD9/b5oiE/uwxm/EUURir9C4DAGBG1XlWr/KpkbCeG+vV8RBOuIZ0mo7QrCwu04fFmeAU+8LUiiI3py+TkIl0zcMQ66+Wq4VJtGcliteCCAHbcx0W4p+h/liUdRGwMKrjUvkR48Hls1+VvX+Z53p++wnnr3URshKOu67fDDsKLVj74b5z7ukdEdxHKJs270PQcOkZ5TKHwqWCvPLEecoe1HIuUn8Deqdu4Pt55xMoj6xhNstNdWFen8ZHPsSacoRRUwVrTvHrONAgemtcEd4F5WSXbAfV7lDbWFJgtkn8meKgRWqAwiKD1Z737pZ1q1Y0vUC4WeyRPiZK1tZbcsKfIsaMLuSjlEHE8Vlxa1RDN1sHz+3cHAmliaqIm4xQ4z2LN1HzMvvS/cNVdq3HLNTVmIk4Jq+vw0HUWtwQ3q/FSC+Bf1ciBvcWm28XlgYit4bMckokNTb0DlP9Mi16w1/JztLNtN4PCeEIsyYv0asUQGPJ5W76w/YHp06IDG3JUKuqR3HvzowUm1cZRU+/Tv2fA/63EFMvuTC3XvvnOobHzV8zg+fAvH92HIlPkvFnDAOm9cFJntseXsqgZCGy50xP4MTilVt/SIr2/rxrhKBaL/Z7sJ57dWLlSIfFLBzU58MWQXxVxxUk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M2hSN2dka2FHVG1mTGFlNTMvelFqRWFpNFlMVDlXb0E5WERQTmhjaHZYbjNX?=
 =?utf-8?B?TUNYU2l4OHJUUUdnb2ZhSVRjaWdLZGZORDErOFdtT3RTZmNFMEhQU1F6cDd6?=
 =?utf-8?B?b1ZUelRvK2h2a2syRVlhRGUxRnBBc1E2eTFGeXo2MUZoZWhaN0Z5VUpLVy9q?=
 =?utf-8?B?NkZKMlJ4Mm43OUx4TGFQSXJjMWV4OE9nazNqSFNYQ29nNHRMeW9FMWVxdkRT?=
 =?utf-8?B?QW5FYW1kTmJ4NWFMOUNRZFNFMmY0U21xeVZ1MFlma1JsRk5QMmlDajhneUh3?=
 =?utf-8?B?YjhmQVRqb3B3cFBicCtPakc2ZWVIZW1iVlQyY1k2VEFKRjYybEFYQVNJKy9O?=
 =?utf-8?B?b1ErMzh6ZXVXbG5hemVBM0RlcEpvdGdaVU1QODY3TXVkam83TVJTRUI2UUFS?=
 =?utf-8?B?Ujc5Ulp4U0pra1BLd3dVQ0swMytCNko0MlUwS2hFNUs4aktZa3VBZG5YSDQy?=
 =?utf-8?B?cUMveFRYOVpuTHRaTjhYOVVCOUlBUEIwUGFWZGw5V1l6ZldPRDZqK0paU2Er?=
 =?utf-8?B?UVd1TDJyWHFYSTM2NTROZWhmbzBWZWpjMXRzVnF5Q3M4WXhFR3l1akkzLzYz?=
 =?utf-8?B?L0ZURDBnbHp3ZUV2a1RlNlgxeGk3S212UTJKZmJORW9rNmV3blcwR1FYMmdH?=
 =?utf-8?B?Y0xlSndJVzVUZzRRZU1XTlhNeit4ZjJyWEs4dTZCeVpyWndqZDNjRmlLYUR3?=
 =?utf-8?B?VEUrK3VJSUdDMmNseXZMZkVCZmxMMm5ZQlg3MngrUVVKZG12TEo1OFhmTXEz?=
 =?utf-8?B?d0xLREVQaHdIWUEvMzBhbGdhN2V5cFdkd1JvSWJ4Z05FNUw5RUFqQzZYdHJN?=
 =?utf-8?B?L1lVTHl1dUtZOG0zYnpmZWhDcFIwQUJUTGo1SXlNT3B6eU1CT0JZL3p0NGk0?=
 =?utf-8?B?cldpbVd0UVpkUk5UNUFwdXJBK0lQTWVGRGJYRC9tR1ZZSHByaTlDSlovU0M3?=
 =?utf-8?B?RG9xUlRZck1aZ2U1R2h5enVBMk41cGdwUmlHYXFmWjJNekxCUHJwUW01clJW?=
 =?utf-8?B?K0orUjZhaEQxb2lVUXRnbHlTMHhiU1F3QU40K2lVcTFqTGhFSWREQXBPaWxi?=
 =?utf-8?B?WVdMd0ltVVU2ZnpRQlk1UEVzakE3dVpFK3lPN3VFNEV4S1dnWGFqdVpJY0Q3?=
 =?utf-8?B?Q3BzWGd2MVUxQkVqNEZWemFNdStGZkdJc0pFa2J4bEdqeEphMWswT2ZrNUFv?=
 =?utf-8?B?anUrVStVSEI5dmdhYXp4c2lCWGJFQXYyOXJJcjJ5alpXZ2xQR25uRVFQZmly?=
 =?utf-8?B?d0p6cUwwdVRCcG1aN1F4TVNLbVRPbkRMY3l6ZTRoSHQrWXRnSXhiNkM5YUd2?=
 =?utf-8?B?a2Q2SlA5anljeFhHL2hQSm1DK3ZkOTMzY3lHZ05ZaTd3c1NyWjNqcE1DeFJp?=
 =?utf-8?B?RmNaNHdSc2tlZjBSZGVmMmF2OUN2a2VtTlhhMm5oMEpXek43dWJFaDlPL0x1?=
 =?utf-8?B?VUpCUnVPbGNiT2JZSS93UzVPV1l1UWhpU0lkVE9FajZKelM4dElmdGdheUhZ?=
 =?utf-8?B?bDlaZ2FGZjA2ZTFnK1FkTVp1WGJjSWtFZEJnNWxyZWdCNWJOQnVtaVN6S242?=
 =?utf-8?B?NS9DbFl3d3Z5ZTVDNUdJOHNBOTkwbUovOThlMmdEaHBLdWVJQnJZejE3cC93?=
 =?utf-8?B?VVVPM05MQzZvLzdxYk0rdmE4VEVldmgvRy9ydHFEWEZaZWFPaXN4MHdlNEVF?=
 =?utf-8?B?cFp1MGkzUHQ2dlRSNEd3TjJuakFkVTNKQ3dwRzVRNEk0WHF5ODlsWjYxVHhM?=
 =?utf-8?B?ZnptbGNmUElKYjRrUUU3RTN2am5DQ3hPa3RZeXdlZHFWQTMyTlhEVC9jeDBX?=
 =?utf-8?B?V2h2eE1hZmNrRUJBRzQ1YXdRVXBYNjAzc0gyV1QxUHFDOUluazRjK3JmaTMw?=
 =?utf-8?B?NXFCSjY0UGVncEJPWjNtN1c0NGU4emhDaU9PaXRWMmlLd2tPald0ZHhzR0I0?=
 =?utf-8?B?SzVyWHVPTnFwQUJ5eGVqOTBPY3d3QTNNR2dHN0p4Sll6cTk1L0FwcjVuMHVR?=
 =?utf-8?B?NzFEdndqVXBPRlFTTTRqRld2enJPakQzMVh1Qmdiazl2K0J3ZVdzbk5MR3Bl?=
 =?utf-8?B?WGM2T2k0alhxT2JtcTBtQTJqNFRUOWZNbU1lejdNbEdpUDVtek5kdVk0NjdE?=
 =?utf-8?B?NVpiSHpoRWEyTTZoTzhjNXh2UFBETElnMXVibkNBSWlCbkxxbmZmSXhrT1E1?=
 =?utf-8?B?NVV3RzMwNTd3K01LTk9SV0ZKSDA2Y2FEUjNiRkhhQUxmNVJLV1RBdXZxN3Fn?=
 =?utf-8?B?Slo2eWQ3YXkrLyswR0xLNXBDbnB0R1dZWEs2aHNEVlN0clR1U1lkdWM3TkpE?=
 =?utf-8?Q?/eDks5FdsfFLzfQf7K?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43fc728e-006c-4b94-6853-08df55ad2550
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 04:30:25.5691 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XnWbTnQx5Sp46c5TrOQ/xJRAkQFZrAqirf127hEXYDp6LCG2dVIx986nDljgIoS1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8799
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



On 09-Dec-26 9:46 AM, Vallem, Praneeth wrote:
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
> Without a VBIOS image there is nothing to query, and neither the
> mem_ecc nor the sram_ecc helper is valid. Return early from
> amdgpu_ras_query_ras_capablity_from_vbios() in that case, as
> amdgpu_ras_get_quirks() already does for a NULL atom_context.
> 
> Fixes: cc0e91a75533 ("drm/amdgpu: Make VBIOS image read optional")
> Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>
> Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>
> Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>
> ---
> v2:
>   - Move the check to the caller, amdgpu_ras_query_ras_capablity_from_vbios(),
>     so the sram_ecc query is skipped as well (Lijo).
>   - Drop the KUnit test patch; it tested the atomfirmware helpers, which no
>     longer need to handle a missing VBIOS.
>   - Drop Harish's Reviewed-by, as the change moved.
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
> index 27d65e6e7d30..ead09bc01008 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
> @@ -3366,6 +3366,10 @@ static void amdgpu_ras_get_quirks(struct amdgpu_device *adev)
>   /* Query ras capablity via atomfirmware interface */
>   static void amdgpu_ras_query_ras_capablity_from_vbios(struct amdgpu_device *adev)
>   {
> +	/* AMDGPU_VBIOS_OPTIONAL devices may run without a vbios image */
> +	if (!adev->mode_info.atom_context)

Please keep it as

if (!adev->bios)

Thanks,
Lijo

> +		return;
> +
>   	/* mem_ecc cap */
>   	if (amdgpu_atomfirmware_mem_ecc_supported(adev)) {
>   		dev_info(adev->dev, "MEM ECC is active.\n");

