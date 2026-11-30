Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C5A606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 20:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4Sm8fEX9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2689410E187;
	Mon, 30 Nov 2026 20:16:55 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010028.outbound.protection.outlook.com [52.101.46.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6156810E187
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 20:16:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KnrlRWLJDIKt9adRQTnnnp8OpAzZjpwGuGLepPmzu3/t8QsSqTYojSG82PxdbKV3FwP/XwHljk+d5HoePXZcdq/eOuho863q/Wv0ZvIAB4nTl8Jy8WRR//pqSQGRq1+8373ZnIVYuM/aLbmhVjwMLM8+HbfopSFvaImPzJHtz8qbtzWLRL45WsYTmEkUqHqDSlUu4JWFFHykaTVR8tAlK5Jecx2ABF8YlgQptqCGfbCqPt1bB1M+a0X0QLQCn++GIqdq1/OsAwxkONlF4TmS8ri8K8XOrYjKGlwbfjcRQrE2maAjGIsqRc9t0mEqXBR7z4/04O1QythUC6QRuLH5tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xJ15AkpTJE+XARW3+ese+TSap557UQOBGK+rwUNhd9o=;
 b=K/JE/xbXQafTbI4lqM3j/Cp/SVVZEZL/BaK2jbhLuqlRalBr0k6bMF1L5l+BGNGFpOmmAlDjaKudKz7Y1D/dfqDyVpo5MTq4AIooVCIntU9TNHAdUkjUClf0IqpnKRl1F2le2S+caSlMvnmKDXjpPEV2O09za36oAHbDTyvP6NL0DwH2Dlpoz27WHQ279o21ZbZf+RS0odhKik/PXNKQcHnZDwMa7EAUaTFDTF9QlIstuDVfkw7QoZ/57ALT+G37+f+AWmyP2aPzIFwvSHheLHvTA5glSDP7g+6RDwFwbd8jWtmQ2plNJrNFrcHSb8lsLjp0bO2EpQApFYvpOp3XMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xJ15AkpTJE+XARW3+ese+TSap557UQOBGK+rwUNhd9o=;
 b=4Sm8fEX9DLRhqW3NzuUmk3TexDzkYa9iBPPkTeFhpV5/lerd+fbfxQI8yoq7f/ikxTqFZZOCMlNQr9/dRDoYyDlDbDhoep1X80oCVKd7PtPHhO893yaq/xzfwFl3hh2YZzASwqghfnBm7cC7wMJoEGES2NdjBk8pssvIABxiqF4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by PH7PR12MB7891.namprd12.prod.outlook.com (2603:10b6:510:27a::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 20:16:45 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 20:16:45 +0000
Message-ID: <3e9ca892-6601-495a-9f54-91dde10ad079@amd.com>
Date: Mon, 30 Nov 2026 15:16:43 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv2] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
To: Mukul Joshi <mukul.joshi@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Harish.Kasiviswanathan@amd.com, philip.yang@amd.com,
 Sashiko-bot <sashiko-bot@kernel.org>
References: <20261130195618.524940-1-mukul.joshi@amd.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <20261130195618.524940-1-mukul.joshi@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQBPR0101CA0320.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6c::15) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|PH7PR12MB7891:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f189991-9cff-4c8c-716e-08df4f1edafc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|10067099003|56012099006|11063799006|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: njoqZdikihOKXKxL+jCRe5ng2f+Jcf+TSWpAbOowyNCsHsmWz/zJOaZ2mhybj8oDhdhG0MV3R7TbbS5ZFtskFU2I+YlYbHUyjbBWRSb3DqnAcm8J066DLfi5P7i5fsTch0NpHMGNOyKwybfTMBI5v7yuzvVbpD+X7HaPDvdBHZsmE0eE/zIUyIHTDcpwHVgrxyOqWFl3pdGz+LW3Fm16ut/mZ0Ypa6QLfpLJqj8EP/ZP4IKwfu1NZAjpSLQVPJSzS5ZOQT6K44y15zsN6GLcPKioCwsudL3+RyfRHKHaFu6WR/RYmwzg7DkYku9pO17+DQI/rCQQ1CSN5hKsimd9XCvoDaC26HqzUi36IfCHfxW5TsJBcuYFBeWyWOzkVB9vvsxSmO51ITRNUYzukgwBzGBEMngXRC6QjSJHPcKwGdj0lkbtUKgk3WRBTkmp+15JmFJV5VWqBZ0/VldwOcIpYi1oZ1yve2mBwwngn/nd6wq+8k3hVQB0WE9pKvTGD1iQGjGEiCMYuubvB6MTVnIQGHnNLD2O7vzVNPKgvNT42FPD2g8QqILHvBH/1QRypLgi3UqBKu++iYBPIMHbvBbsJlEAsFp7cN0txo2oPTno+koXIVdjedl5aQ9TgqzaLdPKNPCSyJAg6ta89qiKzEZLHtZCy0aejTPamKE0Dj1xQgo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YlFKOFJNWkl2UGl2V2s2Rk9OaEdkOVVmNHpyT3R4d1hRN0M3RUFZSHRkdVRh?=
 =?utf-8?B?K1VEOEMvckFGdmxOdTBkeVc0b0c2YVdSN3MrTnFoTW8zQTYvTEFvT25hdjQy?=
 =?utf-8?B?YkN2ZDU2UXlycFFPNWoxdUxwSVcyK1RGTytjYy9UQ0kxcmpHZ1k0U2F0QU1v?=
 =?utf-8?B?ZG02UzNlL3NOdC84Ky9GUTBSdlBHVDBMS2RuNDhZSFZ2b0wyVjdrMHIvVzIx?=
 =?utf-8?B?WE84SEVyUnZ3cFhnekVvcjNQUHJCV2FmY05IS1FNaXY5NmlRZkRwM0VqOFVC?=
 =?utf-8?B?NjNxWVNDVkpNVGZvYndTQUVIdHNsSWpNRU9RUVlOeXQrYjREeU9PMk5YMys2?=
 =?utf-8?B?Z0FYZjhuWktDMUt4S0g0bkd0VHBnVEZORldLeXp3T0greVBNd2JvdjBsUm5x?=
 =?utf-8?B?eTMzQ0F5QzZOL2hlTzd3SytRUElNQjNTNVNFek0yUHlFeTJWTm1rZFZ0azFv?=
 =?utf-8?B?c25uZ1NSYml6SUdUZFo0WmhRWHgyOTJpU0VWWHdscmxVSVVIUldxUUthaFM5?=
 =?utf-8?B?Y0p3T2FYUzlkaHAxUlJBa1VPN1NMSWZlaUtLN3ltV2VKV1FtZWRmS2ovNXRV?=
 =?utf-8?B?ZktpTXdLdEpMZHk1dUxNMWswbEpjYytBeDZRU1p6RVdFeStHSS9MSEIvZlhO?=
 =?utf-8?B?ZnF1OUUvcm1DMFprK1JTV0VRTkx1cktENTlyQ3p5a2t2YVhXK3pHZndva0lE?=
 =?utf-8?B?OFlkRzkxVWtUNkd3d0krYU1xS0d1SjZJMEptS0dzaXN6ZmFPK0M2M3dVNzR6?=
 =?utf-8?B?R0Y0c2hTeDdURGhiMDQ5RDRDbnFXQk1SZVN6WEJYdXBMZ1ZIamQrKzc4T3F0?=
 =?utf-8?B?V2UwVkJTK1dzSWRoa0srWm5ON1hneGd1M056ekZpNnNaTnlSbUY2TWVIVlhy?=
 =?utf-8?B?dVVES1F2R1hHTUhabUNVQWxzOGR2N2EwZ09vU3A3YU55VFpiaVNZcjNZdVY2?=
 =?utf-8?B?M29XYW5vTzFaWmJFYUFtK0ZqRm9WNmo4THcxTlZrM0RRc3JnTi96WENpeGtS?=
 =?utf-8?B?ZU9rMzNkeWVjNXJ4TXZrNjNYTE8rdENpbmhVZ3RsdkVCa0ZOUyt4RU9PZHVZ?=
 =?utf-8?B?dWhCYjdMTjZNMngvbG1EeDZkYnI1ZHRVbE9tY1pESG0zRXIvSVN0THZPN2Z5?=
 =?utf-8?B?cThOQzRVU21KYTh2cW0wL1hUQVBkclg5WVlvNk0ra1kyL0VROFl1d2NiSG9I?=
 =?utf-8?B?clkySi83V09GR05oY1pkQkt6YWRzV2JPTFdaNEsreEEyUE5hMFRiUDJoUE92?=
 =?utf-8?B?ZFMzdHJSUXVyZUVMK0RQY0t5R0dsN2VUQnhDTXdHK25id25CeFpWdXVDUkt0?=
 =?utf-8?B?UUhUMCtLNmVHY3RZOWlIU2tTdTZhem82dVE4UGR6Znd3UldTbFlZMVVnaHZM?=
 =?utf-8?B?d0JXWkVsbmxNaVE4dGZQNk12TjlyVnhpTnFpZWVoNW9jMW9tQWJDR0NTYTU5?=
 =?utf-8?B?Z3ZjQkVwdGFGMHNpOHVkV2VvMnp4bEJvMTk4UkIzZzFXRDR6cHNuOFI1NS9x?=
 =?utf-8?B?Q2c5KzJ0SDJRbmlwOTVGY09jQ3dWM1RpZkhQbGpVZkdOZ3FqQVI4a0wyeWJE?=
 =?utf-8?B?ZFNFOXJqQUNEeTMvSHdadG5wZlJwc3hrVGk4ZXUwdnVOb1ovTXVncTMyWTI5?=
 =?utf-8?B?L1E3OWVDditMWWtOdDVoM0VNQWFEd1lvWXlvOG5qZEtDcUdpYWxVVlY2TVVO?=
 =?utf-8?B?dkU2YXF1R0ZEQ0FLUFRUWTJxUE1OeXBKZ2JiVHBKNTFOeU9zTFZEUlo2N1ps?=
 =?utf-8?B?UkJsbTUvSHd3NVloYzBsU0J2S3hRL2xkY1YzdTdYclVTU0JJdjh4eDlqZEtW?=
 =?utf-8?B?UElDdHd1empNQ0lybkQveUtPNmlMOHVUQnUxZWVJZm1rR2J1U0NHcmhLanI3?=
 =?utf-8?B?N0cvQlRTUjJCOWdwOUIzSHNnaWdkU2c1aldQc3hPcFM0dGhyRU1LMW9jb25M?=
 =?utf-8?B?UGhCMENUaDVYRUY2VitxMDU3dStnUWNwL3VFUkpaWFM5cjhvbUE3ZE8xKzFz?=
 =?utf-8?B?dGEzK1hMMnNmUnBFcEZtZTNlOFJxVDZtSWtESENEdURRMnlOV01jcEpNVnhU?=
 =?utf-8?B?RkFRWGNWalo1S2ZSdHlrVitoVnNrMU1NR3dSZnloVEJBYUdhRmZLWDVVR0hF?=
 =?utf-8?B?RlMrUEVaYmlORnNLaVhQVHRyYlBiUTM4UWpVUlhaT2cxMWtjTEpTajJIbGor?=
 =?utf-8?B?dVhtSFlzVlVKZ0RPWUI1Smp6MmdwZS92ZE9vZ21SZ2plV2h4WVAwaVJrbG5W?=
 =?utf-8?B?ZDJkL2NheThOUjFGV2h0MWVTazhvcW5jZVlHdWpSbytvUGhzM3FFWHJKOVBJ?=
 =?utf-8?B?bXM1cXJ5VU5STm5uS29aOGI3SU5CRmNLRUFWQXY3YnNNT3FFK1Fwdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f189991-9cff-4c8c-716e-08df4f1edafc
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:16:45.4591 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sw6U7W8BRJD4XQSebbPIWIH1JwBSSQqaC27bIW42jsNi9fSsggVdOCH948uD1mjjtYPJ9BVr8ydu3oSAjAaTrQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7891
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

On 2026-11-30 14:55, Mukul Joshi wrote:
> AMDGPU_UALINK_ACCEL_STATE_ERROR sorts above every configured state, so
> a local peer in the error state passes both the "pPod configured" and
> "vPod configured" checks in __check_local_vpod_integrity() and is
> treated as a healthy vPod member. The local vPod is then activated
> around an accelerator that cannot participate.
>
> The error state is also entered when pPod validation fails, in which
> case the peer's accel_id is unvalidated firmware data and is used to
> index vpod.active_accel_bits without a bounds check.
>
> Handle errored peers explicitly: fail the integrity check if the peer
> is a member of this vPod, and skip it otherwise. If the peer's
> accel_id is out of range, its membership cannot be determined, so
> treat it as a member and fail the check rather than risk activating
> the vPod without it.

An out-of-range accel ID would be a bad ppod configuration. 
__check_ppod_info should have caught that before getting to PPOD_CONFIGURED.


>
> Fixes: 448a35158bee ("drm/amdgpu: Assign accel state based on ASP config")
> Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
> Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
> ---
> v1->v2:
> - Ensure invalid accel_id peer fail VPOD activation.
>
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index 0982d8455b0c..3adb12bd9df5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -1180,6 +1180,20 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
>   		}
>   
>   		accel_id = peer_info->ppod.accel_id;
> +		/* An errored peer's accel_id may have failed validation, in
> +		 * which case its vPod membership is unknown: treat it as a
> +		 * member.
> +		 */
> +		if (peer_info->accel_state == AMDGPU_UALINK_ACCEL_STATE_ERROR) {
> +			if (accel_id >= AMDGPU_UALINK_ACCEL_MAX ||

I'd put the check for the error state first, even before checking 
PPOD_CONFIGURED.

Regards,
   Felix


> +			    test_bit(accel_id, info->vpod.active_accel_bits)) {
> +				dev_warn(adev->dev,
> +					 "UALINK: integrity fail: errored peer accel_id=%u is or may be a vpod member\n",
> +					 accel_id);
> +				return -EINVAL;
> +			}
> +			continue;
> +		}
>   		if (!test_bit(accel_id, info->vpod.active_accel_bits))
>   			continue;
>   		/* peer device vpod not configured */
