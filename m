Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669F6606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nloj6AP7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 029CA10E905;
	Tue, 15 Dec 2026 16:23:57 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011014.outbound.protection.outlook.com [40.107.208.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 436A710E905
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:23:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bkG65Cbrmcy19GuvOPIcBOYRkaqRlakoFbWtqdXPB5GkxoSgAgFsj8ptjvg6gGEeWylG/zkyit5jjCacxh3QEcxFjM0tzcHOVl5zuhWIC3Vis9yl+E7OrBwmm2e/VtKUhpHSUqbuj1EkpczxOO1jwNcnnpnC1pKfNuHIq02ceL5qCjrCl5kQhZdbz2OAXd8hzde9bG0yipsSnbTFFQjntW+k2AKd2Zz0RanIczsezP6uOEx0/MmWicBtJtUrx2BtpIj/B6R0hZ+esNX5OpoRJlqVHgGnTK7Qj0214RbDVvdCGjtXgrbKxfszikRPKBfGG5AYbg6LTDngIeq3Dpk2mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fFBvgNPIBwipIFZae3y7XsddXPSNXRxFM1rTW99+Ps0=;
 b=xt2eiFx8cMH28b0ci2IfNuTetWlQsUBQND26zcSurQGQ7Wo+8TeziDG2gj1eT6RLDDcXjvGwb1HDnt3TutHRxYDmKGsxgAdUe0hlr6QO6sehcPSJIhzdzQqHuCZWadl3sFTftJ9p1lOFow4IbLVDqSc3cTMcDgZEqL+OnONNs5yqUGxX1WeLqd5s3CS01qMWbZQvbIbB2oDdCANiyWT03a6YXRL9VzF21tZhwMVivWR99MSTu1IU9EVZRcYfT9afgtIGyiRIlZPvXbv4GodyFXuqkhLh5ZMIUoYuF6ghWAoWOHZaytzyQ4eShrKjprDoXIx4j7MFDpCab116qI5X2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fFBvgNPIBwipIFZae3y7XsddXPSNXRxFM1rTW99+Ps0=;
 b=nloj6AP75pCxScCaF8LfTkxk8kHzBrjvWAWI/bC+PH6gLEy3oJ4BV0hUoEBwCRgSkHbHvPH5hHesEyt54LkfkF5kg36l10fRbzyDAnccQJxEecfAZsAzsUAW68a6KnlQ7ScK/LDo9zDqo21lngdxLSAzrGHWu1CplA5CCH1X7HU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 SN7PR12MB8601.namprd12.prod.outlook.com (2603:10b6:806:26e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 16:23:41 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 16:23:41 +0000
Message-ID: <7baaa866-9e52-43dc-b2f1-8303c13d982e@amd.com>
Date: Tue, 15 Dec 2026 10:23:39 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC
 11.5/11.7
Content-Language: en-US
To: Gregory Pappas <gregorypappas@thundermail.com>,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com
References: <20261214004730.111129-1-gregorypappas@thundermail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261214004730.111129-1-gregorypappas@thundermail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR19CA0027.namprd19.prod.outlook.com
 (2603:10b6:610:4d::37) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|SN7PR12MB8601:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c0c2a7c-7a9d-45d4-7bb4-08df5ac7c842
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: f/8yGmae/bipbyCeN5O9L4sXusGOYt5OCnk47CkyVSFSfW8Z6MmBNh9gDCPAoFvI3raH0hIu/NhLqLIRepilGOo6IpkRl3H0J7VGYxxMSEbaDwlcwK+Rl56U58rIb0cKG9+VLWEjZ24szDHMh3naZ6mtfUcUzcss0H8vSQ1P5lMK8jUwVptA9mDuwj2eSGOma8DF2P/17BqpI5fKLXYf0Kxn1xfkm9zMiouB4kGtpHijzh/AF/2yrvxQqFoeBEu5F2gL99ouDSAlIxLVxsFbI+xSQVDwWqouoH9GdNP3VL+GRbv0ydsh5uHf9hwtUduid/1aCbN4KyqKHjas5memY+67TcHdY70UTpr4unVDFE2Z22xWk0qbH1GeBYU4xrx6hGYzE87ApAmXII2t1Cu2oQDQzphxuSaWDvzU1yEoXOM54Dr0IITf2Te0mJez37+IQQkH1eAZWEyx5yj+PTlh1PLmE8ARpiGOoesTX+6lmd6TJP4fGhIRcqtEqRghLg44ZVQL9UeHNJVUZWds930qUZ5PFVldA67W1/CYf0JhJn2P22XY2mPcn7yiJ1B+hXaBMrKLOyj21+E3qV28xC6+71jNVQ34kTQCSS3QpggX1oDQRfq2kNDEDTdMHNMwktq9
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OXIraHRUL05LWjJGbERBVHlhMEt1ZGVqUHFCeVI3WjIrMWZLeEMySDBCVWZr?=
 =?utf-8?B?TTJReHZLY2YxbWFIWGM1bEhvVlc5YnZ4MnhuQ3NsckhFaU1lR0MwcUhINVRL?=
 =?utf-8?B?RlJ4cGpxL2lEcWJyZTBpUlFSdCtQYnlOcE50MDB6bnRibGxVTmV3dEVDTXp2?=
 =?utf-8?B?WmczT25LNWdRay9NZGQvM3Z4Y2k1R1lhbkxTWDhoejg1cGtEcVA5ZHc5Rlln?=
 =?utf-8?B?L0k5UDJqNHJBT2FBTXRrWnU4YnNYa0d2dUF4SHlDQVQ3TC96R3JwT1RxbTB6?=
 =?utf-8?B?QkUya2taUEx6TWNyenZOQlFueHpuNG1lTU55V2ZRTk5QOCtiZ2pwV3RSTWw5?=
 =?utf-8?B?TXJYalo2SzVlRk13azNZUXk5bTJRQXhkYmRmYTE1eU9yOGtpS2xVclZkVVVT?=
 =?utf-8?B?cmpyR3R1bWQ4aUdtS2kxOFptSW5IeE4zR3QvMTFXajFvR29IQ1hsbGRvVXNV?=
 =?utf-8?B?VnYrQXBZSkZHVGxNOCtKbWdkTHVwdjY3Wm5OMUhlTTRHUy83Z2lNQ00xeVNx?=
 =?utf-8?B?RXRsYzZFZ1hkZlU4RVdIWjNKczVqU0ltVWRMM1p5ajNMc1NkY2lndUxvTTM2?=
 =?utf-8?B?VHZSWTJ5S2ZyWTN4Y2N1blI0UXJaRFE3dERnVUR4TEFpNHFyZFRFVktRKzZL?=
 =?utf-8?B?MjJsbUJIVkx2akp2elVVQWVadUJmY2FSWUV6MWVHTHp3R2VMcGRFcUFvZldm?=
 =?utf-8?B?NFcxbWFFa2N1MlBxQi9RUndra2pwWG1XeDY4bnNRaWoyajhFenk3SERzYUhH?=
 =?utf-8?B?TmpNMWdNSzJMY2xLek12MURidUpSdHVOKzBEREdtcDlCMTFKbW50VFB6ckpX?=
 =?utf-8?B?TW1HTTRKdDdBaEdNbzUwcDIzc1VRbkRrR3QzV0dzM1JBNmpTc0ptTzNkSXJE?=
 =?utf-8?B?NytFWVh1bGtaWWkxekphbkMyWkhsVWI2K2YzeGF2WXJlM0ZJMlZoMUtwdGJh?=
 =?utf-8?B?OEhlUmFWR0xTTWdydGo0T2tpVGFxWkNnSFlEajdYVStwOFR4UGJpMm9wYzZi?=
 =?utf-8?B?YUwwQXZNNnJPU21aRmdLd1ppTmZoTEJwRW82b04reUJnOFVuRVZZQ0kyVHZ3?=
 =?utf-8?B?Vk9QamloWkIzdzVhdWpKY2loZ0dBYlJOQWN6RXhrQkNKODNMck0wbEFJWDVE?=
 =?utf-8?B?OEpITHhLWG1tWk45Tmc5WG1oRWI0eWs3ak82L2wwTy9CaXZnSFFNd0lvY2dm?=
 =?utf-8?B?UDIrL1UrdG0wVWdnZVQzd0liWVZtaEgwaGRMTEVaajlaRDN2WFlnWVdNakJk?=
 =?utf-8?B?SE5WOVFVczF3NjlKTXF3cTBrS2pKeURZRXI5MEladGhKQzMxUUpMRFNjT3pK?=
 =?utf-8?B?M25acXpkVWYvM2pwNjlvWWNsdC9oYy9TMUJKbCt0OEc1ZUlYM2xJcDkzK29D?=
 =?utf-8?B?VGRwK3dFWWdaUmZ2YS9NUUk1dzVFeWVYMk5qVWFzaW5wNHFxUFJzb0lEcmFL?=
 =?utf-8?B?WDJBOHhiTjNXSEcxMDE0L3JLQ0dSNTY4cmNjaGcveDcycHVkUkd5bkZqZkRq?=
 =?utf-8?B?cERDUWk0aEZwNlpuU1FSeTBYS09xSjBPNGUya29SMGY1RXFyTWFlaU5GbURt?=
 =?utf-8?B?MHlaT0lXZThzVm85U2lmZVlSYU9pclJZb1NtOWVCa1d3RzBDeXI1anU0Tmhr?=
 =?utf-8?B?VXZRTzZORjJOQmYzTUpYZVpGVWVTdEJGa25UY1Y4VzlZaHp2aThLT0lrUm9I?=
 =?utf-8?B?ekU1Vy81RXlBNWUvcWVaTk5Xa0Q3NEZ1L3NKWmMxR01xK3ovN01MV3EvbGV3?=
 =?utf-8?B?WUFvQU85SjNvVC93VFJmMDhmWTM1YmowK3pjOEp5Vit2dXY5ZVlNRnRhYU5B?=
 =?utf-8?B?Z25KdEdjWFNuZG03RVI4amkvY2JWb21vZ0czL3htdzZxRlZhcnJqUUxjdHFa?=
 =?utf-8?B?eXVTNEIvU3dvYlFJbGZvaGFxNkg5cUF3UTZSdlh6U3hGNXp4dTUxMUE4c0RJ?=
 =?utf-8?B?L1BZNHBjVTZycWdZRWRLdmFnQnRVQmZVOVJ2eHRIVG1hYWw4cnF1LzkvcUIy?=
 =?utf-8?B?UnZ2a3ZpQnkwTFg0U1ZzbDA3MWlBeXZWQXA0TER4UmhTNjdzdjJXZTRYQnNF?=
 =?utf-8?B?OEVzZXE5VEFiYVRKV3g4MWw1ZHBMTEZTak15MnQwS0xJOFU4K2s5eHArMmtz?=
 =?utf-8?B?dXo3U1BIbVlBZkZ1VUg1MDlLK001a3ZVQjFrczRTclNkN1Bzc1MzNGZIVmNl?=
 =?utf-8?B?N0RPWmlnbHhYZGZhdTZzcDB4LzJoOTRnSWNMeW9ialNmTnVqc2RUZXdvS0ZC?=
 =?utf-8?B?dGJObFFsVERiNUt1blU1ZnVYcUYwa1F3M0xuUUpPdnpFVzE2cUxMWUowVG42?=
 =?utf-8?B?anFobStSUTk1dUtYcUFhNlZxUE9PeEYyZmF4aTJWSFlCL0RWNE0zUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c0c2a7c-7a9d-45d4-7bb4-08df5ac7c842
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:23:41.6239 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2yZ8Ql7syKN/+63t3Ibfa/O7OzUFvzUw0ACRb1POa36Dex9QzUAJoIe+qd2aiv2rKsCxkG3VahGOs9ekToqRRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8601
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/26 18:47, Gregory Pappas wrote:
> GC 11.5/11.7 APUs currently reuse RLC_PG_DELAY_3_DEFAULT_GC_11_0_1
> (0x1388) in gfx_v11_cntl_power_gating(). On bursty GPU workloads, this
> causes gfxclk to drop by ~300-480 MHz and increases GPU execution time
> by ~15-40% (tested on GC 11.5.1 and GC 11.5.2).
> 
> Set RLC_PG_DELAY_3 to 0xffffffff for GC 11.5/11.7 to match the Windows
> driver. This eliminates the slowdown while keeping power gating active
> on longer idle periods and leaving idle and light-workload power
> unchanged.
> 
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6293
> Signed-off-by: Gregory Pappas <gregorypappas@thundermail.com>
> ---
> Changes in v2:
> - Keep GC 11.7 in the GC 11.5 case (Mario Limonciello)
> 
>   drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> index 8a63c68..426ce57 100644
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
> @@ -5708,6 +5709,8 @@ static void gfx_v11_cntl_power_gating(struct amdgpu_device *adev, bool enable)
>   		switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
>   		case IP_VERSION(11, 0, 1):
>   		case IP_VERSION(11, 0, 4):
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
> +			break;
>   		case IP_VERSION(11, 5, 0):
>   		case IP_VERSION(11, 5, 1):
>   		case IP_VERSION(11, 5, 2):
> @@ -5716,7 +5719,7 @@ static void gfx_v11_cntl_power_gating(struct amdgpu_device *adev, bool enable)
>   		case IP_VERSION(11, 5, 6):
>   		case IP_VERSION(11, 7, 0):
>   		case IP_VERSION(11, 7, 1):
> -			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5_0);
>   			break;
>   		default:
>   			break;

Thanks for the patch.

We did confirm this helps performance of such workloads.  But we need to 
study the side effects with internal before deciding what to do with it.
