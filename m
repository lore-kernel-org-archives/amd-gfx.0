Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372DD606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 04:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YL/PB/Al
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7CC010E083;
	Tue,  8 Dec 2026 04:57:21 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013039.outbound.protection.outlook.com
 [40.107.201.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7F7B10E083
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 04:57:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wy0kdFZLKdGGOpfo43GJMSs9jvkfR/xfr/e6RomAIf11F7h19/UlUko0/obwfnsvhzGXoH/dT+0tZKNrh/+EkKPbAOqxwE0VhD4+7ax7kX4EnyZ3f1HgeC37VTEB1lwWFsTyRcNo6A9i+bANK0raIMm5G5DI074Iglb6vBG5g9YC5gf4++3KoQH6ZwMkA7XPb7aDKgEoQvp9OATysEbwDv12vyBfoGFQqLRdAIPQoNCFoLxn60QUTpbim2QHwUcY2NrSDZTU0coO+sRh9PoMyaOAmFNE6NKsQBWfDYlrIsg704Tg3eGikjwVsuPo19v0E8dWk0PaAeRUc/1cFA/ftw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bquvhy7DfjY02ueDb6Nnf2trdw62mceulnb/jtmaa2Y=;
 b=G0StoUuYDscZywtdIEwuAGUki6XXI2PjTQAyMayA2u9nsd4bcubyecfMJmFo27wmjcV7Ai9dopR57//XjnJNRofJvt82FkItQe/yRNFeq2hm+3WQnC/cw9Z5cdJBLMXAqprjJwr94Vb7UmjXipWqKYMKGn/qXY1ncizuxqWeraCaMlL+0XLFNEuMW2m+BbZgZuv5QOuJDKi/5Ubtpkt7VeKQPYqJaiGjmFQHLc3cDqRa+bzC/uwKpoaXW7G/4zLfC+39sm5lbc0yNYJT0SY4884vfZoIUqP+IL8bMZPMXHwo/6RDQZa3ttA8/DZHW8Ku0dcwkxaW3z4u/mGLEk6Oyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bquvhy7DfjY02ueDb6Nnf2trdw62mceulnb/jtmaa2Y=;
 b=YL/PB/AlT7p2VT2+6yhjCPNyMMh0N2l+1dXfs0WfQuX4I6oVrjtUZk0MtGK0ON+QZsI+R0na0YMdabg5aH5kbsb886F6id3ZyavSe6gUAF14ck6h3v7MYNbXsrgauzQhEODIsQUx3U/9J5TOMc6URj8A8VEZfKI069wLm19ubgA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by SA1PR12MB7102.namprd12.prod.outlook.com (2603:10b6:806:29f::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 8 Dec
 2026 04:57:11 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Tue, 8 Dec 2026
 04:57:11 +0000
Message-ID: <944e4ec5-42ee-4d06-98f6-9b00ba50fb0d@amd.com>
Date: Mon, 7 Dec 2026 23:57:10 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/amdkfd: Report the full SDMA firmware version
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com
References: <20261207091144.1953839-1-Jesse.Zhang@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261207091144.1953839-1-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0195.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::17) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|SA1PR12MB7102:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c27215f-052e-4e7a-aefb-08df54e7b81a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261021121427099003|10067099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: PG1QCTcVCuu5goKSftMu6wy1JKXt8SvHuBjJ6crhx87clgSy6MDPRbiT5KBux2qCFmdbZjpXKPn3ZQGOy/c1Sqc2Kn2M1MY7Fn1fuL6WTeNIYNOa45csmh035dXAFzUlgu6Adrl5Nrw48OxqwYgIAofUCMxodmfM4bC2pu0Fqyz/PkfbPBMwXe1878PZJw1Fusje6L0dIUOs6rQAAg4NAIP7yeKYw4JwBlvEq7HFJ9edDAldI4fZPFPMf2cBKyJN5ZuXq0n201L+DaBcF+h4j3Z5zTxMlMege6ZxT8sMcMjjCgA9/FQ0yHr/tZR/jJjR4g4M0Qxv4a3m+xVyI65OeM6HS7Cof74vks458u67L1r7+dqZ7h4BBYNK7G7AI1iFuu1X3PHxdSaswtWUOsJwbQG30+VjwPGvx1n6+FNE8li+pqKlNeBH4I1iONiH9S5BQQXrw7CDn0uH+cdyaUExG+R9IVT7R97meuSttiIMzkedcyTA1xLfaIDttD75MKHZO1E5yPSrocW8JsvGovIvuyu0tVTJWvSvrNiaRAlJtBsPjjHkGYk6Do88kt+JbVWXKppxTBQgDhLjQ99pUcU/jQTzL2/ZmrM+oAkjtbKC3DOD+G44MdUJNyVhZSSTMv2KbtZuXX5ppZn1VLCy3zAuyrK+h4zoY9vWvUaRJnjdTLs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aHBaejRHRWNQWjVIekpVSUxWMlUrWHZHUnRTNTlNRjVJNS8wb3FYbUViazRk?=
 =?utf-8?B?UDZmUzhaTVpxMjdwdHUwQXZxVzc3dG0zMzhCeklnU0p2WHdoQkZ6bjFFbnJt?=
 =?utf-8?B?dStkNTlxanVZZGFvNUptcUZlWTdQZGNtaFg4NHR6S2l6SFIwYmxGaDFBaVBt?=
 =?utf-8?B?d2ZWcnlPbGxDTDFMb2hPRFE0WUlGTUUraUpqZDB3S01QMnoxNEYwTFhmVU11?=
 =?utf-8?B?MEJSVFBKTFZMUXlwa2Rhak95anlOZGUrUS9yKy8zWGdhSmp4SzVkd0xOdWVm?=
 =?utf-8?B?emI3dWxEY0RwR1hWZU1uYzdlbXhuY3lZVVE1NjlvdGxXczRvTkdraWRNSUNp?=
 =?utf-8?B?d0dUcjhySkVkT2tFdTI4dXZOcUd6dmoreFBmb2gxQVIyZHorbFFoeHdjbWRP?=
 =?utf-8?B?MjhiZXJHUlpVUFg1eFM3SVVqcDFxRlc5NHVEaU96eDcwdjQ4KzNrSzlBYlZI?=
 =?utf-8?B?VFRKallKYnNlMWt5MFNQZGthRjI4b0h1RFJJTnZ1U29uUjJQeUlUUTZ3dmlE?=
 =?utf-8?B?bkJPMDhtVnJPQ3E5aEFzVytZY3p0SUdxMTBzVXNyZjF6cFhNQ1k3K3RWV0Rq?=
 =?utf-8?B?TmJVYlI1NVp6MVh3cyt5YUVoazhWdnlST2lTNGR4dmtSeDZzbGd4dWEvS3dE?=
 =?utf-8?B?eFA2YmFOY2QxME1Jd0lEVnIxd0RNUDlWWi9rUFBYOUtBTU1kemYyOEhBZDgy?=
 =?utf-8?B?aE1sY29uOW9yMWdVR05WTG1UVVhjVnBONW1tNkxhcUhlOVVXcTNrZGtEeWlB?=
 =?utf-8?B?WkVUUitSWUprYVJRMnpDaFdBYlNYQnMyNENpTFV2U3gvdGlEclIybUU5Z2pV?=
 =?utf-8?B?TFF6dnZqYnpPbndMLzhoVkdDZzZ1WDMyYytnYUFmRms2bWxhRjI5ZW44M1pF?=
 =?utf-8?B?SkpSSjVmTklCUFErWi9uc29TZXZmUWJtNlg1QnBFN1NpVWxyTzJ3OE9hV2dl?=
 =?utf-8?B?Q2wyVlJkRFhQbHMrQ3grVmZEdGdpcWVMQkZTY3lMbWdkd3RZaXI0WUdqWmo1?=
 =?utf-8?B?TUtDOUQvSmhjRzZoMUl4N25iUE44ZkdIU3FxZk5nLzVQMW9DVGJhckpNR0tF?=
 =?utf-8?B?eHZveGNPOEJJUkdlZXlBN1c4dUVqcms0UWFCTmVncWVQQ25id2Y5OUNvekM4?=
 =?utf-8?B?cTEwV2M5bHpsUy9GRVM1SDNFbGVIVTU1NkFFOXVaMDlnOGlOdGlBajI1NmF0?=
 =?utf-8?B?K0pSdytmZkQrQVZ6WFBIQjB0ZC8rNWs4a3JvRVdzTkZvU1hPNkk4QUVDQ3RE?=
 =?utf-8?B?WjV2Q2tOQllKSXlOVE5uZUc2TmhqMUpNNHI3UG1rZlNvMHBXS2VISXdhM3VY?=
 =?utf-8?B?cVozSWFsRWFpQjZ3Q3pudjJxdUF2OHFqRG80SENHTXU0K2laUkhoaEFiOUc0?=
 =?utf-8?B?dEZPTVRWdThjL2lYQmNtcHRRNUNEK2IxaVdJTE0raDY1bTNia2ZsWDl1dVNN?=
 =?utf-8?B?NmFCdVVNaWxIblBqWnQvVXl5UHlkWTRhcVYvbHhCTHFOV3dWRHNnRm5XWFV1?=
 =?utf-8?B?OEpVeWxZYTQ2bTZ6WkZPM014WHlOenNHVGtWeW1UR3pxbFRtZTJZYTFwUUxk?=
 =?utf-8?B?ekNlNEFOL3dDVjVpaGJwWXVsT2pKbTF4YXVEMlJpNElSVXhoeE5HSVRlVDZX?=
 =?utf-8?B?VFQvdC9oQ1AzNkRzZjZEOGxJQmRkN3BiMmdFK0Jnd3lyMmlTaGZvU1RLSDVN?=
 =?utf-8?B?OExGOHpVMUFkaUpXVmJFTjczcWJVK1ZRRWpFREJrc2lvemlXbC9lMno4eUs0?=
 =?utf-8?B?UjB1Yy9hQ3VlY1hHdENaK2tpdzQvcllPUlBOTWJnWFF4cnl5S3RRbk03RDhU?=
 =?utf-8?B?THpCM1c5VjdlaWpjU01FYzZMZkNwNGtMUHdSWERHMmM3a2pkUDVGOHpDY3Rp?=
 =?utf-8?B?cWhDSUl1bElKaGpTWUZIUzNQeU9yL2xsclVqT1d0S29kWGJZU0ZJRUVmMjg1?=
 =?utf-8?B?bm5LZU1MbTAxZDZOQndROHFxRFB6OXlxcG9hQkkyMGJCRWRLVU5JRTNyMzlF?=
 =?utf-8?B?NHFmR05mdkRzM1FDeVRrY3VwZlBRVytJTkVMeFZXL3ZsSzNhZWVTZ0tDSFlE?=
 =?utf-8?B?RklmWDVSSWcrLytZaXlLRENYQXJlb3ZLMC9OQTRob3phd00zRXNzWEErM2ZG?=
 =?utf-8?B?bHNwSkZ5aEtqczM4NFQySUJsUlBFNmVnSVVHMUtaWFJvVXM5T2ViUVo4cGc1?=
 =?utf-8?B?WmFFY21oeE0wdVErMmZQRW94SEs1cHJMUUovc1FoOFFrNWttQXlJNTFMa01W?=
 =?utf-8?B?SjdNczFPVk1CSmxoUmVkamU3TFlveFFlM0hCczUyaHB6WUdrVGRtbFRZQ0FG?=
 =?utf-8?Q?CDVlqssTmHLJJcWYOv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c27215f-052e-4e7a-aefb-08df54e7b81a
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:57:11.4679 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8CR788+/b7MfxlktJRVh9TBShKmW+EwaALmeY/8V4xW4InlYFy/7+REOZXscR1eoro+Lw2i9MkOxJ3N9fcy7JQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7102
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


On 2026-12-07 04:11, Jesse Zhang wrote:
> On Navi48, KFD topology truncates the SDMA firmware version from
> 0x00798e96 to 0x8e96. Widen sdma_fw_version to 32 bits.
>
> Fixes: 5ade6c9c35a8 ("drm/amdkfd: Report SDMA firmware version in the topology")
>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_priv.h | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> index 4950a8b9d162..df6e31185b6d 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> @@ -356,7 +356,7 @@ struct kfd_dev {
>   	/* Firmware versions */
>   	uint16_t mec_fw_version;
>   	uint16_t mec2_fw_version;

I'm just wondering if the CP firmware version should also be 32-bit, 
since it was in the same commit that you mention in the Fixes tag. 
Either way, the patch is

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>


> -	uint16_t sdma_fw_version;
> +	uint32_t sdma_fw_version;
>   
>   	/* CWSR */
>   	bool cwsr_enabled;
