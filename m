Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FA3606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 04:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3d1E267c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D15710E04F;
	Wed,  9 Dec 2026 04:52:24 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010015.outbound.protection.outlook.com [52.101.46.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F71A10E04F
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 04:52:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NYp3rlE51H9ki9ApASZHZBWz3DD6+mHYYqsOw6Pmn389Eb9yMYTzOG9JWypNKwwOoj95bNG70/rLzPYJ/EY5cKxyFGskomgK/65sf+E4VCyhH2p3kpt7NrI3ceSpWi1ugNMlDaJhatwQTt+5i0gFr2MOfXRh0D+7ecGSefUrXGJzpx3IW05YSAclGoiZAdsQ/W7qect+R1oLVW88zyD+D9fRVim2UCMsZSWQi5feM6WoDsKbkJRvMm1Jqy6QQnAlYNAiDiVS0Owync5xYweCj9n42vgt2c5PkCr6I3udfnGr/SzDS/sLcKGxWywDo73noBvvyRV/73by61e5naZuUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+pBxpZxWwJTLGctkKvhQB/nlIER22WBNQf9JQUAQlFc=;
 b=P4ySND5YonlggJm0rSQgvdnOzOXPpsLuhCASyqw+R7nVd7uqIxkqYi4KxTsVpFgw9NEr5yi1apj+qJSdBvZ4jzbUTxFajgemM1uNicD7y35ALhwRTD/rflWzu/if3HQaTwGsajCzPAg1OaQRJEgfwGXVWHbDD9EKYnQRIXbyXgxvwzwOcivznverc70Ki4hTS4/jKt425sXWBtqIVIc2d+OacCkC1cGxv6yyW2fU+kW/jSlEH+rjSb1kHHKrFm79Lxl7cCoau+rwQPcFQ1nl7MINwzz/5o+SHpEzoo1LhyjzETQmMtXBBb9brEzovosUbaXXMpg0dpg69cWVVScKiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+pBxpZxWwJTLGctkKvhQB/nlIER22WBNQf9JQUAQlFc=;
 b=3d1E267cCBCRikLIrCrE6zeH8cJvKRRd5zKvINqxGDOq66vgXnZBAQNwh68V7jFVvF0KwN3eXpXSxaXt+JKajg3n+llbbTnKZMSwpDPFkrIbXpiNDRJfCJ/OENAuiTEG17WE3EwuINurRTqRHMQtTlTZGBhYhbR6maBkMPcX/KM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by PH7PR12MB8053.namprd12.prod.outlook.com (2603:10b6:510:279::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 04:52:15 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 04:52:15 +0000
Message-ID: <fc2171c9-6dff-4b14-887e-c332535776a6@amd.com>
Date: Wed, 9 Dec 2026 10:22:10 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/amdgpu: fix NULL dereference in mem_ecc_supported
 without VBIOS
To: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: "Deucher, Alexander" <Alexander.Deucher@amd.com>,
 "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Zhang, Hawking" <Hawking.Zhang@amd.com>,
 "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>,
 "Averineni, Sai Ankith" <SaiAnkith.Averineni@amd.com>
References: <LV2PR12MB903269ADF21F07A887784E338FFD552@LV2PR12MB903269.namprd12.prod.outlook.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <LV2PR12MB903269ADF21F07A887784E338FFD552@LV2PR12MB903269.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0049.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d3::12) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|PH7PR12MB8053:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a704ca4-9a0b-4a65-91d7-08df55b03231
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|261009223027099003|261009221227099003|18002099003|22082099003|56012099006|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261022115727099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: qiGfYZCyXvx9c4c/t88/tYiLTdeF6XaRMJ1kk6wgKSv4TOqhyCdXZK8WB43vS/0pYKXlpXI0aPq6cT8d1flgiH/ZlbnVnqiqROEoDHP6SSKVhdLxO68gJki34WMnkBWh5Ga00N8CTW45Tg8p0cg7erLkVyIyLWRlR5bs0adB68TeM/DQ8CCCz4kW+2SDaCEl/OqgYDDiJuVOb9fPwPSxO9/rK+NfeIER6Ydxq7m30b+mynWkw0dGww91o0Z1aGschxCes0oNFwhP54mNuSCHUusc7R8ernpIyFqldCcDhMjlWRIFNmOCn1USq/dLsp03mWHxYAgZqjSmAqW4rTShgZugYSwGHiafpFROpiKtwbqdrdN0slZ3GzQRpTw8fV945ENlesLNYz9e87AkiuI60MWy77W+OE3e5C4RzqJNAw2RBQqTsCr5KLAf9AG4LYi/lSC+uCnl80kPzxHhySkiNUY3QKmz+pn257Siho3qFrhQocutu+ZQDPmtEGbhwkM2nfZXrUddHi98L3+mZHC3bA5CpJp2yMgiwz41JxNj0+gRTJ0HE9o0zy170opVuSbIEJ12vw6+xYrtmraIdNJnXtEqKiG/70AfxDN4R5AgqUdRRDaxNLbppPNMA3PGbydrhWYH/Zqp/azolwmeG3XRr2ehgZwAd+CLVKf4FPm1kw0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vy93R1NPNVFLQVBBcmJDcnhsTWhRRFk2KzFGTHpsSDlXeTZpUXI4WVNGNVUx?=
 =?utf-8?B?MVhHNkU1dE92dlhrcnNXMkJxZEdNcDJ5elo0L1M0ZUErS21rb1BBMGF1d0k0?=
 =?utf-8?B?bExTYjVLV3Y0Y0F5cEJpMG1IWlVMTXNkNlB2eG1sRWFkZXBxQlRvS1BmRDF5?=
 =?utf-8?B?SUhpMHBlamJXTVVhekJ1WTRiNFZmaFVZSGo0LzRPTjRFbTczYU1OQUxUQm10?=
 =?utf-8?B?Q05LT0Fhb0pWK0NzWWhJdm9jd3BxMGxyOVVkQWhheGtWYjZYTUUwZnhSNTNY?=
 =?utf-8?B?dmN3RTFaTVBERVNTQVBhZWFZeEE5MU9pU1NZQ1IrTmxmN2pacys4Yml2R3Vw?=
 =?utf-8?B?TjZWQlQ5bDN3T0Z0RkRNRE1DL3pXZmFvQ3ZER2Y2bGZST1drRk1QbTNkVVNt?=
 =?utf-8?B?TDZCWC9icmdSUTRSRjQvSjg4QlZ3cWlxaXlGMFhKY2UwTG9BNmlaODJsSzFS?=
 =?utf-8?B?Rk82MXFNTk9zM25RVGRZSHorN1dMeTM4dGhaanZNRC8rYk9nUllCVFh4azY5?=
 =?utf-8?B?bHlac3FBdkJpdUdySkVraG1OSGpBQ0pEMW9MYjMxSXc4RmFyMFZYN3RXTEpM?=
 =?utf-8?B?ODk5RHhYa1ppNzFJT1RGWUc2cTNxUVFVL3Vqc1JaUU0xbWczZEJ5NHY0MWk2?=
 =?utf-8?B?Q2VTSDFaQnJTZ25SNHZGSTBZVHAvTnZGSlFuT3hGTDUyd2JNbnI2Qmd3ZUZD?=
 =?utf-8?B?dHM1MHNEVE5POW5VVGQ4am9ER2RuTUVWMFFRWFhNUE1mZU0rbno1M2cwK1lH?=
 =?utf-8?B?dnJFVEtQZFpwVXNWWnVPeXV4NGJpaVlNWDdDL1hLVmV5NjVsSTRmcFhGOVds?=
 =?utf-8?B?TkZrMjFPd2taZ0JDR1dJQ1MvNlQrK3EzTFVvd2VMVm5ib3NQYWp4eHAyM3da?=
 =?utf-8?B?UTBUVzVYRSs0SjlJRXJLUmUweStiQlovS2lKaS9BSW93ckRsZkk0Q1RTRmRJ?=
 =?utf-8?B?VXF6UGJLdzVRZnZaSEg2c0tIL2szdDNHaDlWU2Q5eldWbEpHdThQU1BqS1Nz?=
 =?utf-8?B?Zm5RTFRYMWN6ZkV4c3FmQ1c4bmVDT0NETGpqZWR1UXdwdGtKakl3ckE5TEhP?=
 =?utf-8?B?azE1UkRmTitSbko0T0RUQ1NpcHF2ZmJmUVNzN2pydmZvLzgzNHJKb2lRTWhF?=
 =?utf-8?B?RDMzOGVwQ2VnVm9mTnVpb2xCeGs3NCtLSXorZGxMU2VQaWpzTzFpenRneVlH?=
 =?utf-8?B?SjVMUjRSaTlsNHNSRFV4eEFZN2U1clg3NmhJejJJQXlEUHB4OVZsR3NyUnVP?=
 =?utf-8?B?bjB0ekw5K1diUG04UGRVempUdWxRdUxPcitGNFBtRDM0SXlqdnQyWi94KzhC?=
 =?utf-8?B?emlXdGRMRE1HZDdSUk1EdUJWQU9QQlRqYjVyRHJEbzRkYmk1VWVsTW1ZQVJl?=
 =?utf-8?B?ZVRQY1ZhNUlnQmpjYzkrVlZDMnh4bmN1KzJaY3VGeXJvdWs0TDk4eHVaV1Bw?=
 =?utf-8?B?WEJpQzdLMWVmTEo4RUpKcDBGWXVhVGwzQ2l1Z20yaGRtWW10bEFyUm83REhE?=
 =?utf-8?B?cHFsNkdpTWtUM2hCQlFzcnZNSCtBR0ZCUVNwdStXL2dtN1crWUYwa1hoYWtL?=
 =?utf-8?B?d3JaKzlTV0Z0Tk5UbFV4QS85SXpUdlFab2E2eHR3WjE4TmZEN1ExSE5EdUdm?=
 =?utf-8?B?NTd6NE92d2Y3M3NWTy90eUI4K3E3OEtZeGQyZGNjeU9uK3hWVFJDalNQMnNK?=
 =?utf-8?B?bkJHdk9mdjJybGdMYXpvekx0Z0E0dkQrMksvYko2NUNHZ2U4R1hPUERjb2J5?=
 =?utf-8?B?NllPejdnT1F1dVByWVBsTUsyWGNsNk1TZXorN2RMOWxVMlB5d09UQmljNmQr?=
 =?utf-8?B?b0FWWGtDLzZXZDdQNk1LUHBpRWQ2c0ViWXZNZ3UyREdMeVBoNHdwakV0ZUpn?=
 =?utf-8?B?cWRndFEyaVJhclNReCtrMFM5YlIvd01pTXhFMTdwU3pjT2NFdDZ6V3VOc09G?=
 =?utf-8?B?WmpFcEROTUF6M3RML1RlZkoxRThuQjlNUjRkTzBNVkVTRVhJT2RVNkYyUS9l?=
 =?utf-8?B?NmtTS21MV0xMdkV0aHhpSDZvdjRVZEdId2QybC9ZT01ySUllbmZxK1lkNUxV?=
 =?utf-8?B?OTlKMHc0dWRsKzZOQ1c2NXFBWjVuOGdKVXJaYUhOYzNvN0F2WjArRGZmSHI1?=
 =?utf-8?B?STV2ZXhKV2V3bC96ay9lMUhTVXBvZEJSK0NYSTdDWm1XWXJXKy9jM2ROV0VU?=
 =?utf-8?B?TFdLQXhqR0N2S1NOSzEyUDZFTm5nbWx3Z1FTanpmMEpIMVRWZnRBeXBkcEEr?=
 =?utf-8?B?bjZsdG8zZ2FQOGNPOUZUVkUzZ0NlenJOVG0wUG81VFZCNUFCS000ODZsTFpN?=
 =?utf-8?Q?LRpD2Gnrv2Z5noNZXU?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a704ca4-9a0b-4a65-91d7-08df55b03231
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 04:52:15.6668 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 04sX4NuGNLTsGjKOM/x4crcD+fE6YGvpsOyZ8QtHoefoEpWV2322EY5OzMYKatAD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8053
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



On 09-Dec-26 10:05 AM, Vallem, Praneeth wrote:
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
> amdgpu_ras_query_ras_capablity_from_vbios() when there is no VBIOS
> image.
> 
> Fixes: cc0e91a75533 ("drm/amdgpu: Make VBIOS image read optional")
> Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>
> Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>
> Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>

Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>

Thanks,
Lijo

> ---
> v3:
>   - Check adev->bios instead of mode_info.atom_context (Lijo).
> 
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
> index 27d65e6e7d30..f5cc11ba9d3e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
> @@ -3366,6 +3366,10 @@ static void amdgpu_ras_get_quirks(struct amdgpu_device *adev)
>   /* Query ras capablity via atomfirmware interface */
>   static void amdgpu_ras_query_ras_capablity_from_vbios(struct amdgpu_device *adev)
>   {
> +	/* AMDGPU_VBIOS_OPTIONAL devices may run without a vbios image */
> +	if (!adev->bios)
> +		return;
> +
>   	/* mem_ecc cap */
>   	if (amdgpu_atomfirmware_mem_ecc_supported(adev)) {
>   		dev_info(adev->dev, "MEM ECC is active.\n");

