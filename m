Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EB5606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 00:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bNZdR+h4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD70F10E0D6;
	Mon, 14 Dec 2026 00:32:36 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012071.outbound.protection.outlook.com [40.107.209.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6A6610E0D6
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 00:32:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VrabB+9TdKDIRPTqGf9ehif9IZXnPE060zBgqsogr+t9QLKZQLArApf8kIA6XJlzlS9kudisbA8pJmLFaRBs9UrV+Oyj+dDAvKws5QHlPV5r7nFfXePdrQHXe4UQpNZi0GFfzMcclscPNTzhXwTLnBk5me1oEoFFbwRD345LmVvppQlowD73zONnhxcg81FalBw5lVMB+ej8AJYmd/dT39FzSrfhd4V5Ufj3bh0t74y+aVtne5GBnl+Y18j6UQveI0ynC8TMexHRrAl2rp1b09biyrhQe8UBU5/bmMDuq+eAosCEQ6ltKcYO7Pfj68XnRQvPoxIzqONpuNSWPyjb1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gX1zfpsv/pzjOALjnCTG59ct89GhzkFveM0fwwYnrkg=;
 b=YudFRQn+5cJTeeJVuRSjzXfhm9GEe9kJqkzrNMWCMYmw2FduxmsTi5w3ufnK/ixelBkVvKhNFdnQqax2+VDnRg82qIiv8JNGdyztjtbyUulxarX+jdFrB+11GjeJWx2nniCG0TEUmYfqWlnSfSLtBdF5fQL0XsM37fprqLDSZyWyLiQxVbhgdJj2iAyzpn4+ZWmjUZcejVoaMFA7yLdWw0QwjIZkjEUbjlJ9MDLizhtR/fKvLfbSTK7y1U0Tg6Kw4f+zx64hq3ZglCPcmDkOlXzuJYWb9DnBB0j9pN0hNmzx32ZZ/mAT0SeiRFCcVQPwssvRvFLxDgYexf1adcMDjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gX1zfpsv/pzjOALjnCTG59ct89GhzkFveM0fwwYnrkg=;
 b=bNZdR+h4NWhcpTEabgSjvkA893uSiz2w1HHLDsKm00EZuklwg/KV5q9Xt/GKbEsfvJdalmNFKti6Eu/LYFCdu23TjSwdlUmXeVzNy3shk/+5wPGePYox1ij7ESXBIbRcOE/Y7KIRykk/etNSnSnylMaMBkWOiNS0abFAnWE8+/8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 SN7PR12MB6792.namprd12.prod.outlook.com (2603:10b6:806:267::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 00:32:27 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 00:32:27 +0000
Message-ID: <077e2316-c330-4eaa-8bee-ba7e6e3d1264@amd.com>
Date: Sun, 13 Dec 2026 18:32:25 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC 11.5
Content-Language: en-US
To: Gregory Pappas <gregorypappas@thundermail.com>,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com
References: <20261213235351.76627-1-gregorypappas@thundermail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261213235351.76627-1-gregorypappas@thundermail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA0PR11CA0123.namprd11.prod.outlook.com
 (2603:10b6:806:131::8) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|SN7PR12MB6792:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bbdc93d-d125-4e91-e621-08df5979bab2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: ME1cAA71zxZtMY5zDH3qCzoneC4MvWDVDxSug7z4l93w0nCS05OKEP4nIWVq5pUfHkR/F9xH53SGJGn52SkKwZo/h+gMWh/CRblz18fEoPUo9EaKLTU8vQeEeGiXyo+nOhPtq946+xpDlOOR1la4MsAv3nx7J8EYvCcEkP/Z4IxYf2arfNA49ldKghkLC+21cdd6fwxgnsvsJNsENYuuGf2oN/irHwZUPfaBRoEDNwCzQujURCsnQgovM9Nx5iNTljkb151sv434RmMfB6zRt81nkGRxLBA2dfZGajS7d3Cvn7M3LMRP38+iXlBmZaIe8N/vqqzPw/gtT1hAKoTQ8NGfPIKWK1lr/oWAUYUPGw0uFAobJlZaGt7OIL+Z2/MSdg0XfNGH/ZrR4JeP9ictEP15ameq1/MivmGPb49J6kmIkjmHkH9DH+uMbjFIbSoQUS04TS1+L5h2/+BEun+k7SACmuQE/GqkAqPQl4vmszHKzyTMlO+2an9WAwTNRE2exKhntM98U9rg/07N4wMqGCIXt7QwyyVitOxr4wcsBAekneY0WXaxKOcNxhZMdqw16sqny7+wlLJ5M+PNO/glMrf0ZUk0FqWN6nRO/cl3mbE58RdXb5TCGIHcUFj8eotU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UTgvR1YrMXZZc1JKN1Y4WHV2RVpUbk9EVERUL1o5K1JJVXFjaHY5MURqaXBm?=
 =?utf-8?B?elBnYW1jY2lYR0QyQXZLbHRsbElteVg2ZU5lNzBUb3BTUXIydjBRQ3ZsMVFx?=
 =?utf-8?B?OVpuV2NyL3oxb1ZHZmwrMEFCa0FxT2c2MmhYbTJ5OUVZbzJYeUw5L3VNVjBN?=
 =?utf-8?B?YzZXK2dzUlJUS0xkZndxbEIwOTdIVkxKWk4yWllLUlVvaGRTd3FRcHZ6aWRm?=
 =?utf-8?B?ZDBMb2ZmV3krN3Jld0txTzZVdE5PT0hOM3RXb01kSndnWTd3M2NEUklUcU96?=
 =?utf-8?B?RjQ5YnVnSnJ3b2JVTWRxTEhLMWpRYjd6NkErc3R6Q21JVkFjK1ZNM3NlV21y?=
 =?utf-8?B?SnVkZjdLZWd4c0NQcy9EdkR3OUFhc3JsRVBaNEhVV2NhbWhjUUVKcGhmRTJx?=
 =?utf-8?B?WW9GZ1hnN3FkdWZYa1hYa0lDNmFzUkNoanFRT291Rm5MRzlTeVgrRXBLY2Q1?=
 =?utf-8?B?aVplOXpVWS9PRWFvN1VtRlRiUnBVSWNxaXVyMjRSRXgxdTg1ZFRDYUtrT29Z?=
 =?utf-8?B?WllacGNJb1A5Z0FRZjZqNjFJd0VNRi95KzZ3QkpEd2t1bXdhZlJuNkZoOTRz?=
 =?utf-8?B?bU1zMDNNL3Q0SkVOZlJicDAwZ3JKWU9yR0pLZ2tERUM5YktYQ3pES21zWFBp?=
 =?utf-8?B?d2hiaFZIZjdDNkZLcWN3clpEQnJHOWxpa1VFT1pkMVovUE00aEorNEtMdXo1?=
 =?utf-8?B?UnZ5M1hBdUkvd1BTN3NCK1B0cTI2OUdTMnBzZ0xBWlRUbGg1d3E4aVAzQ2hZ?=
 =?utf-8?B?WDJERm9mN0dISy81b2FIUjh4R0Fxb2dNNjJoNVdQaVV6emxQWll2OG5vOGN6?=
 =?utf-8?B?VEtJOTBqRUNxbEVoVmVaUkR5RC96ZHZsODhwNzFJTUhnY2dNUlk3a2p4c1BW?=
 =?utf-8?B?QWVtSFR1R0owUSs0K1Y1MytkNEFKNWRXZ1h3UUxsak1NVEdISkFzU3pqUnpJ?=
 =?utf-8?B?R3pVRWNxTzhST1V6Wi9RVGFzQ3ZTbEZPYXgraitKUzZLMVh3elFDUkV2VVNw?=
 =?utf-8?B?M2VvOXZNSWtMWE5kMlFtbjkweGt1cVBiS3NkOVRNOFl1V0RONUFSdkdwS25W?=
 =?utf-8?B?R1ZkR0dheWtBUjcrb1VxV0I2MlVod2RLVlk5VVU5ZVkrcnVUeTYwV0s5NlR2?=
 =?utf-8?B?TW9vdTkzTEFFTUY0YUF4TWUxOEZOcUo2V1VWcUJWRlJxZ2laVHBvclE5Nk9a?=
 =?utf-8?B?WUlTcWVPdG5ydW45SUlya0kzaUR3aFl6S0kyN1ZzdHRNYjl0TU8vUksrdEZN?=
 =?utf-8?B?VjNxWncwZkRBZzA5Qzd1dlRTU2x5VC9DWlFvczJYemt0UWEzaTc0ZmpIQXMz?=
 =?utf-8?B?WlRCNDVWWlJIYkZoWjJsY2lEQWtCZ1huMXFsZDREVlBPYmJUUm1xZkJmMUJt?=
 =?utf-8?B?S0J4WFVRWjlaSWM1amZYSytLblZ2bnplTWRTM0FLWXMwNVAwNVlYYXRZRk9F?=
 =?utf-8?B?N1pOQVhianAwamluRjJTS1NWZHFqQnJXdmFGd1hPeVZlSEE2U0tYWE5uYnBi?=
 =?utf-8?B?K2pSNkdNenVYVThFNE9FS3RxYlQ0NjdvTVo3RW9lVGg0c1NBLzljczRqT1NM?=
 =?utf-8?B?NFhTWDBFenF5QktQODlFV0RVVnlERmx4bVY2VXIzNHdMQkZiQ3g0NDNPS0hR?=
 =?utf-8?B?dkhCaGVxNmQ5OWZUdVBoa0Z4cC85bGFaU1o3L0JsaVdyYndtbjJra2U4L0tP?=
 =?utf-8?B?UDJlbjQzMjBwMTVYOTAyamd3b3piTDRwTHhWS2htNGl5VnY2RnVkRkllOUJY?=
 =?utf-8?B?TDRZT2dqVjdUQlVlUE9qRzhoTTlsR29hOFBDbGFHWG15Rm1zVWN6VFdPckg5?=
 =?utf-8?B?UkZjcFR5SlN2azdKL3l1eVFEQ2lzc0hrVXh0K2JuOTBwbzljSFFqd0c2aGNo?=
 =?utf-8?B?c0VubHU2WlFmaE93aDdiZkVMQ0RGVktOVzdCRHdrZXF5UXlBck45TlpBL0g5?=
 =?utf-8?B?ekZxd0NsbWQ1LzJKYVk2ZmFuOW5DSjJnbXNrbWNqb29zMGRKMkVsMXRhWGJw?=
 =?utf-8?B?UFNSdWkyYWxLMW55SzgydEVsMm5VbEVQZjhJMG5VL25DUXo1RFppOXREM0hM?=
 =?utf-8?B?RjgvV0drNFZ1SS9PMzY4NEFRVzh6bnVIVEpsanA4a1BpaGRhQ2ZQWkNYQzhi?=
 =?utf-8?B?R1RxdTU5UUVxbC82czNlZzNrdmljRytQL1FJMTdOTGNlblJPSnVkYU93Wklp?=
 =?utf-8?B?WmQya0lseFBScmJKU2pyNEpVNktTWFViaENCR2RrUSthOXNKd2lxMFFxeng0?=
 =?utf-8?B?L2ZQOUhKUjQvWkF6WS9ZZEJVeHllWmUzNkY5Y3k0eTNUN045eHpZQzZHMk94?=
 =?utf-8?B?NWlWaXZtd00zVkJaUVJQbTAzOG5kT0pycTFtTmR5d1I3L1E5bXJHQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bbdc93d-d125-4e91-e621-08df5979bab2
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 00:32:26.9606 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 328Tuoqp+6GEX9YSfTWLpygq8IO+ACofwrgBEVBYFXshVsMXy0a4nF8Hp4OnTmmKEmG8W3sKWRbmYs1d7BvpVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6792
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



On 12/13/26 17:53, Gregory Pappas wrote:
> GC 11.5 APUs currently reuse RLC_PG_DELAY_3_DEFAULT_GC_11_0_1 (0x1388)
> in gfx_v11_cntl_power_gating(). On bursty GPU workloads, this causes
> gfxclk to drop by ~300-480 MHz and increases GPU execution time by
> ~15-40% (tested on GC 11.5.1 and GC 11.5.2).
> 
> Set RLC_PG_DELAY_3 to 0xffffffff for GC 11.5.x to match the Windows
> driver. This eliminates the slowdown while keeping power gating active
> on longer idle periods and leaving idle and light-workload power
> unchanged.
> 
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6293
> Signed-off-by: Gregory Pappas <gregorypappas@thundermail.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 11 +++++++----
>   1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> index 16602d0..eac582e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -56,6 +56,7 @@
>   
>   #define RLCG_UCODE_LOADING_START_ADDRESS	0x00002000L
>   #define RLC_PG_DELAY_3_DEFAULT_GC_11_0_1	0x1388
> +#define RLC_PG_DELAY_3_DEFAULT_GC_11_5_0	0xffffffff
>   
>   #define regCGTT_WD_CLK_CTRL		0x5086
>   #define regCGTT_WD_CLK_CTRL_BASE_IDX	1
> @@ -5832,15 +5833,17 @@ static void gfx_v11_cntl_power_gating(struct amdgpu_device *adev, bool enable)
>   		switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
>   		case IP_VERSION(11, 0, 1):
>   		case IP_VERSION(11, 0, 4):
> +		case IP_VERSION(11, 7, 0):
> +		case IP_VERSION(11, 7, 1):
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
> +			break;
>   		case IP_VERSION(11, 5, 0):
>   		case IP_VERSION(11, 5, 1):
>   		case IP_VERSION(11, 5, 2):
>   		case IP_VERSION(11, 5, 3):
> -	        case IP_VERSION(11, 5, 4):
> +		case IP_VERSION(11, 5, 4):
>   		case IP_VERSION(11, 5, 6):
> -		case IP_VERSION(11, 7, 0):
> -		case IP_VERSION(11, 7, 1):
> -			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5_0);
>   			break;
>   		default:
>   			break;

I understand the caution in not changing 11.7.x, but they're closer to 
11.5.x than they are to 11.0.x.
