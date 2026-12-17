Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9266606A323
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 22:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eLdmeA8N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 759C311342B;
	Thu, 17 Dec 2026 22:10:37 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012043.outbound.protection.outlook.com
 [40.93.195.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 523B911342B
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:10:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nX7fv9Rcx+s3yyiweee52g2ecMVxg7m99OSG8efoyxubADb/17KiaHbGbR2FrIDJ8hXCBc/HwB19kmrT/vhu7Dsk4Rf6k8mVXPbkuwSLMrqgtlD9odEV303x9jBLkseYYZj0abTYVUscWPZTEHBwfYjrOeKq9IFunAlcohdaej6GB59RB/6FX4Ym8j8TU2ZzaiHkaBXKellpS0kx3dVdG7RbYgGRfYo0fJH36TkbgCarEXez9KFB+RT86cQkGy3evPSCgaOOV/NmPycEFABzvLbxDClsPGRM3adFMTUuntKqoKwTNV3sqxptd+ifBbO2CuLSPRP7hT0cZefnyJ2rXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KfifYWahMhdoQVpvVVY7B5+iVt6OwinwTI4qSNY3Z4I=;
 b=XTfHhwqTHbtmjY/1LUnRqNwaA/k8TqrtNf1DUMgGNgolNlfiy3Ut6MrRp0p71brvxIWluCx3XKHRaca0lx0530EqVfqjHbgvKBFQSIZTOUTqGvAbogIpmvheRo3FpNitG83Fa556ZoktjrRQH75T+bvjFTC3gxMrwdC65WKQqF8k0x5gONOb0uNeHKAVNvgS4P3oWZNWcA8ok6fQVu0cbHnC8oq/zAvewHVgKZHy5ArgM3h6arVtuVZizZwNOuAZBx5Da+cuf8TArz79OXOD3ZhJKn1mHrxfOsbvwbrAzQFil/Rh6n3vSBwkhbE0fSwBsJsR8smg4FAwRSWB3u76FA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KfifYWahMhdoQVpvVVY7B5+iVt6OwinwTI4qSNY3Z4I=;
 b=eLdmeA8NZqtxsAiF+CrTK0+VTzbvevVgXSSGr1jkOsLxBQWzBLs7hlcblw5GxKRvCNAauN3P7DoItgBHb/Fp1oFrRKms+xrjEsblP4luERue1cbkmWnoR/X8ftB9apOcq0vLbXx1u4myajs7OkLPTdvCbDuG40z6ioiVSNqjAkk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 PH7PR12MB6933.namprd12.prod.outlook.com (2603:10b6:510:1b7::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 22:10:25 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 22:10:23 +0000
Message-ID: <cab95b7d-446e-4628-813b-2451eb6de858@amd.com>
Date: Thu, 17 Dec 2026 16:10:21 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC
 11.5/11.7
Content-Language: en-US
To: Gregory Pappas <gregorypappas@thundermail.com>,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, kenneth.feng@amd.com
References: <20261217215411.84438-1-gregorypappas@thundermail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261217215411.84438-1-gregorypappas@thundermail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR16CA0021.namprd16.prod.outlook.com
 (2603:10b6:610:50::31) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|PH7PR12MB6933:EE_
X-MS-Office365-Filtering-Correlation-Id: 78c58307-412e-4051-0cb9-08df5c8a8bbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|10067099003|18002099003|22082099003|261009223027099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info: gc0xf9Iv9yDX/giqSPx6XM0SfngZEmk/1iJsH8e6VjeZFy8wQG6mAXntKg+pYpJMS5kxO5bLZL0xkrLzJJohQuTltOj7xyrDBTdtQTEjtvMS5wv0hqZ7zpnKt836mxicYso6dsh1TAtnCOg6M5wq0d0BY1Yy+3yzfR/kzpVZNfUQJs4vvR+26URGQBYKIN7C2z/XbWSsAZeIXiljoYFawPY4bhenjrSXTW05jV+p+JjMThx4xC9ijK2zzpBjzQOePnXweSZMP7v/hD8sUD2UzrzUmtkyFMyjdGTSPTsTvHMJ7ffhrkggSgajAZrD+uhoE/sK9Jb/64uCOGVq5OG3O2GkjO/e/iYkpNEo7xRi9mjotWYElTQybObPkY8HMPUYgHxFtgpp9k5eHtmYLovXGaj5Ev/tXny9YEYejLJOZJ27+gNOOQYESg2PubGZCwDywy9OSzSA0RiWHHzSLau89ju/HS8oo16j4RA8UOuGmsxVppfRjTp6isHp8ykd4YsmfRlyi6RaaRWLkfsys5+7epflE2Zp4Gp4tJuT/5KuqD65wG7SFaeSfvRN41WfUyvy0KlXqzgR8rS2LE2u9fbeCraUro8zeDARbmpeLFJGBkImn9Pm1vZ/GYTAY3kqaMP0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(18002099003)(22082099003)(261009223027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZjEwRFhMYmhiNEYxdHJDZUJNZG1XZ2xhWlhYbEkrcnlWeGVGTDZKQ0dUOWZJ?=
 =?utf-8?B?eW5FKzZSTWQwWjFVR0gxZGRiQXAxQTM5Wm1YSG55Z24wdCtuandNVmwwK2ky?=
 =?utf-8?B?aU9rcnF6WFpQR2FEK1JPeVgzeFJNR1d5R01vaG1nb3F0SUQ1SGtiaTZieFJw?=
 =?utf-8?B?dXh3MnVWN294QTVISHVidVI1WTlnekxrSzN5a3o0eHpMdnlCRUlwTGVPOEtI?=
 =?utf-8?B?OEt3L1BMZzlBRnU0cGRwWmVydHBzOGFkZHFxYU9YS2UrRFNYdEUrdXlFclRm?=
 =?utf-8?B?dDcrUWhyM09iN3NEVU1ncTlCYjNvR1FOMlE1OVM1Q2l1NUtaYmZFQlZUTHE3?=
 =?utf-8?B?bGVmN2dnV3c5NmkvdmRhZDI3S3FzL1p3V05nRnIyUjVaNWxUempMNlA1L09n?=
 =?utf-8?B?aXNvQlhPaDRPYmJKcERBTDV0U000U01lazFlcDhMdGhzdW1peXRTc3MrVnNT?=
 =?utf-8?B?RWRjb1ZxemZsa0tPckdFTXh3KzI2bXMwVG1yaDFWa25PenYvMUlnTDRmOUNR?=
 =?utf-8?B?emZOY0tIUDAxWmI0VWx2NUx1QitWZ1daSU1ZRERkK2NhR3ZIMVFHTUtGZGE2?=
 =?utf-8?B?cUZJbHIxbWdmL0VWMmowaE9XbFBoZHVZYXVEWGsyeFMvMDlDbG8wNlJ6VjNQ?=
 =?utf-8?B?czkyMzNCcW1HNkZBRGlZOGJnNVpHOW9uMVNtZE50OWhFTE1SYzRtbTZGclA4?=
 =?utf-8?B?a1ZTcjlKK0NldWJOcUx0eXJMZmJkUzYrc2VHejRVMWFrMkwxbEtEajRyUUF1?=
 =?utf-8?B?Vml1anRRbGtVS3huZGtLWWQrQVdDQ3pBVlhBZ1ZESENzMnZmRVd5aGhZbjZw?=
 =?utf-8?B?dmhMenpGTVVzYmEycFh3cEc3SllLWGVWNUhuQkFtZVAzVThpSUsrVUp4NGFq?=
 =?utf-8?B?aDA1bDIzem1lSFo4Vk1IeWRheDl1RVNiTWVTTmNBeDNUa1p1eU45RjA0NkhC?=
 =?utf-8?B?dlJKT3ljOTlVK095eTIwQU9uS1lXNnh5dFRjUUcxMHVHdE4vZWEvOEl3SGRO?=
 =?utf-8?B?UTJ2WDBQMVdjRXRhRG15UzMvUzY2S2tqS0l1cnFLaG8rUU9JTm12S3AvcGVa?=
 =?utf-8?B?dWhkWTE5VkFPWEhsM1Z5OHBVQUR5cTY0Z2Fyd1RXWUtrZmM4NW1wK29JMkU5?=
 =?utf-8?B?ZmEwc1FOdVZtMXVFaGJNUlF3U1FOM2Z0R2xQRnpCQ2I3TWtRV0xkLzFwZ05J?=
 =?utf-8?B?VnVxYWd6TWw5RTljMEhEdkdQQStneklvVDluOEhCZFd0WC9WWklnckVkQUNG?=
 =?utf-8?B?ZHhaSUNTT0ozUkxJMU9LMVplQTgrRmN3dkVtUCt2VjRhOTZOTnN1REswWDN0?=
 =?utf-8?B?bXVQVG9KRmxUaFZGR0drbjFFOEw2aUJoMXJhVHgvamJjTk5MZTd6a3FWczZr?=
 =?utf-8?B?WktseEZob1piZ1Zrcy9HSHpzWTNCMEpMeG1OYzFMSmFTOFY0dzJuNFZSVlFY?=
 =?utf-8?B?WmZ3RUVoWlhYMkdZUUlBV2FOWlNmRU1iaTJmNnpQQzNYS0lOOFZERE5BeTh6?=
 =?utf-8?B?cUZGS2tsRmhrUm96QXZ5aW56cWdISzZXRHNKeE5MQ2ZOc2RUVE4ybFpDTkY2?=
 =?utf-8?B?NXcxUkFiZ08wdUVkNFA1YXl1S1B1eVIrUXNoWTVmZU81NXo5MFYySmJvUmtk?=
 =?utf-8?B?dm5seG1QUXF3c1NVclFSZVR4QlhQTDBFOFBUOVdLUnlldmNna0hWdGVONE5m?=
 =?utf-8?B?S1pYSG54V3djeDMyaE05K3AwYnNJbHo5V3VpYTVkeUh5VllqS2JNZ1VsN2px?=
 =?utf-8?B?NXU4Q3VlMStzSTJIL256bUNXbUNrN0ZDYWQxR1FhUDdHK1UwakNyYkZXcG1I?=
 =?utf-8?B?Vy9RQ1NtaU9UVzFXUGZ6ZXZyMnNycjhOdFlJZHQ2R0diY0ZqNitFL3h4S3RQ?=
 =?utf-8?B?OGV4a0JsZzVmWk9DTFZUd2xUSkUyTFpybUNDcG9RbHFNUCtvTEV2WTZReE1V?=
 =?utf-8?B?OWhvWlZBU2FiZDBQdXBhRmp6ZU91Y3F2OUEwVy9GVE9PLzBsNWVWM0cvQnRL?=
 =?utf-8?B?eHljbVBxTFVCaStRUU1hR2NWY3NZZWtJVWNZNTArZldZWHpHZHM2bzlZa1hu?=
 =?utf-8?B?N2VWVE0vT2FhSGRyNmhPOW4yM1FzTmh4cDE4UXd6THg0aVFZL1R0dVA3bzlz?=
 =?utf-8?B?V3JRV1IvWFpRTUlPMDBRdzFGWE8zWmZPTVBXbDRPYjNLV2lVMlVjVndSRnZJ?=
 =?utf-8?B?UDhQV3B4K3ZWenNPVjlyQVJ2WHRIMndFRFpqSWx0cGFIN3pUQ3krRTAreHJB?=
 =?utf-8?B?Q1VDaFgyY2NsWUh0bjFZOU9kQlV5RHpaaThQV3VTODd1MVBOWXhjRHBiK1lW?=
 =?utf-8?B?RUhyaUxPK0dka0pYQ2dYMW5Ub2oxUVhYN0xRV3JSOGJ5RWR6MHhMUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78c58307-412e-4051-0cb9-08df5c8a8bbd
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:10:23.2387 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HBrM8vYO/byV8PpolzTAgwjNuErHG3vMyP8bl96tyyGkjdV19HhQ9m3gUrrNi7cZ7bVD8zL1TKSolOQM0hS0dA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6933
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 15:54, Gregory Pappas wrote:
> GC 11.5/11.7 APUs currently reuse RLC_PG_DELAY_3_DEFAULT_GC_11_0_1
> (0x1388) in gfx_v11_cntl_power_gating(). On bursty GPU workloads, this
> causes gfxclk to drop by ~300-480 MHz and increases GPU execution time
> by ~15-40% (tested on GC 11.5.1 and GC 11.5.2).
> 
> Update RLC_PG_DELAY_3 to match the Windows driver settings:
> - 0xffffffff for GC 11.5.0, 11.5.1, 11.5.2, 11.5.3, and 11.5.6
> - 0x1c20 for GC 11.5.4, 11.7.0, 11.7.1, and 11.7.2
> 
> This eliminates the slowdown while keeping power gating active on longer
> idle periods and leaving idle and light-workload power unchanged.
> 
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6293
> Signed-off-by: Gregory Pappas <gregorypappas@thundermail.com>

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>

I'll get this added to amd-staging-drm-next.

Much appreciated!
> ---
> Changes in v3:
> - Set GC 11.5.4, 11.7.0, 11.7.1, and 11.7.2 to 0x1c20 to match the Windows
>    driver settings provided by Kenneth Feng (Mario Limonciello)
> Changes in v2:
> - Keep GC 11.7 in the GC 11.5 case (Mario Limonciello)
> 
>   drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> index da4e1cf9e..262f1c757 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -56,6 +56,8 @@
>   
>   #define RLCG_UCODE_LOADING_START_ADDRESS	0x00002000L
>   #define RLC_PG_DELAY_3_DEFAULT_GC_11_0_1	0x1388
> +#define RLC_PG_DELAY_3_DEFAULT_GC_11_5_0	0xffffffff
> +#define RLC_PG_DELAY_3_DEFAULT_GC_11_5_4	0x1c20
>   
>   #define regCGTT_WD_CLK_CTRL		0x5086
>   #define regCGTT_WD_CLK_CTRL_BASE_IDX	1
> @@ -5826,15 +5828,20 @@ static void gfx_v11_cntl_power_gating(struct amdgpu_device *adev, bool enable)
>   		switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
>   		case IP_VERSION(11, 0, 1):
>   		case IP_VERSION(11, 0, 4):
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
> +			break;
>   		case IP_VERSION(11, 5, 0):
>   		case IP_VERSION(11, 5, 1):
>   		case IP_VERSION(11, 5, 2):
>   		case IP_VERSION(11, 5, 3):
> -	        case IP_VERSION(11, 5, 4):
>   		case IP_VERSION(11, 5, 6):
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5_0);
> +			break;
> +		case IP_VERSION(11, 5, 4):
>   		case IP_VERSION(11, 7, 0):
>   		case IP_VERSION(11, 7, 1):
> -			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
> +		case IP_VERSION(11, 7, 2):
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5_4);
>   			break;
>   		default:
>   			break;

