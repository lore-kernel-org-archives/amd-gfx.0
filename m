Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E8C606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 07:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hrm5p2Ao
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5169A1127F3;
	Thu, 10 Dec 2026 07:15:53 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011007.outbound.protection.outlook.com [40.107.208.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC31410EC44
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 07:15:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rue8yAxoNRc5D49gteiVNjW9u+kcLCs1ZZIjtVDAWU5wBEBrfqMV04wZa/hCn5NBvbZWHQw0PtOwBbjR4tIKGiXl4A736b4yOfLgR9PAZcCd0G2kJDc2DUcodZVNCu2vTvHvd7wF9THOZO/yP3cpO+afQ/ENEmAVelB1CrC4g2tc0jECJHCP9eHAw83pagLyp3oMQlVZs9exBuReLtb7A5LRUplBBI2CJHKmesTQnwaF+ou7CqdLFVROqgttFncjc6izUNeSVtgYSuHNCgJxbXMza+MyNwehDfmYBaFl1vwPlMpWVr5i4fDOj8EYBJk8qYNKt7ojD7oYZcaj51Vsyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Kf358Qc4TaUFeAwC5MFQW3gx5YKCleoAqObqTjOanA=;
 b=CyBLfOu5SGy4PB+qD9842VJRRtxD856tl1lwNJkwNmAeDz2dxaGH1l9HVgR0gFnqy+K83eSbdW/7iHfkthfcTf8v9xNWx82kcdQDiPOxWEhI8rtYI6GuwlmMXiku6DnVzb5RkEGpJGXm56qG1uZKYZDGV4NOdFUeAcYsMk2MtAuBbDV1OyNj6JqJjw6iij/srJ5CaDKSp8iWE3O/mUh34rAjrXMYZurQrf9dwz5ntbeS9HAcJJy9z/Bg0Mjy5U/cNf6DkyaZDXuP4eXXmb9DjfpgbScBSMaKCfu0zega75kefW9N8LkN4LXXn7C8SVlVTpn0fU1IG+Z9HfoJN0/naw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Kf358Qc4TaUFeAwC5MFQW3gx5YKCleoAqObqTjOanA=;
 b=Hrm5p2Aoujmj1TtGrusJ7uWiNqCdyv10FWimEVPFc381fVB64l6+2f+wiys49fg4nd4kqsizFVo3HgCmsRCpuWw8ctsUOsfFC+C55iyJnAFQ87LgvqkmuldjxMIh67yY2SgqzI66R9LKrOtaX7mCsYFASb68tGQuUULaeXRrKs4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by DM4PR12MB7647.namprd12.prod.outlook.com (2603:10b6:8:105::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:15:43 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:15:43 +0000
Message-ID: <acca4ce0-dbcb-45e5-a12f-4e5d4007089e@amd.com>
Date: Thu, 10 Dec 2026 12:45:37 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/pm: fix hwmon power1_input above 2147 W
To: Asad Kamal <asad.kamal@amd.com>, amd-gfx@lists.freedesktop.org
Cc: hawking.zhang@amd.com, le.ma@amd.com, shiwu.zhang@amd.com,
 alexander.deucher@amd.com, Kevin.Wang@amd.com
References: <20261210071431.2936142-1-asad.kamal@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <20261210071431.2936142-1-asad.kamal@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0355.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:219::15) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|DM4PR12MB7647:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c71bb4d-b5df-4ee3-d0fd-08df568d6720
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|261021123027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: b8fQsy8ZMCIfGoE4vtXhkoSaeqr+R++zFdyxj+y8+qBj0Hwj6eIF/KK0zj9zLo6zoWiXaUITdK636AlElJ0GAbsqzsXk79XVjXKCaV5LJyhggVz0CXb1zE3A2THg1rcHrpodPnDP4q5puVuMG7TJ6idVkbHluz2p3bv8sl8tFHh3VwNIamYuiUyh9a+slgI16hc0+gbPSjirHAEtnbxIm6qxff7r2O8O3dYVXJhguLYIkdp98pPONkpeockKj/QfP9pjBLOGa+H+r6HBxhN054pzbB1WWR2YHpPjuPGdGqltSGPskrtEcYvCHpxkzWdj65AVa16l0wcVBdd+cay7fr+oHYeRjyWFt8oTkryrHnR9xUBwQe6MydQsmY/3cSXsegtBzfGES9hpEgkl46EyoxxQGuK3XCcnfyymeBhIsEeWI3PgJqCg6r1x6a5/73ljNrPs+zbiUh88ngvnQJPgiNvFC9gctyFEpypedyDf+vrB2KwvAONxnWboLsniZzmEVWI3a7Pfd6JZABZ91gtke1OIfqJuY50gvI2+9kw6g3fyHeZKis0dwBQkqVBHHNY8Mcl3ZTLSFYL8Qrt92nXY3GOl8ALjoTPzHuvZiQetTVs6Fyd/pBJEurepgRlp2+/Yg3IPTpgv3PVq+RnKHeenHm/o2V+DzwWIFmbaAxTSajA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WFRiMG5NUVRDWmY2YVRWSStOa1owY3lVUTRVanJxRHFxVUo3cWZ3aEMza1lP?=
 =?utf-8?B?TGtyUXlVVHpmL0dvOXlHS3NjaXNHSVVaNHh3bURpRk41aHpuN3l4dUhweVBF?=
 =?utf-8?B?UWZjMVBBOTRYVXZtREZ3TThYb0E4eUFndlM5b3ZkNHIyWTQwQ2tqSDZURmNz?=
 =?utf-8?B?dWd1cnpNQUpvR1NGK1doOENZaTRPNFVXVzRKcnRYMGRBSUxKc29Bc1kvRVJh?=
 =?utf-8?B?OHRqMWVVdXB3ek9kUmdSSWR6dWJleVFYSndNZy9GYm0yUWJSWWMxWVRIUW1u?=
 =?utf-8?B?ZmgxcFNlMmJITkw5b2lET2hGeWN5RG1oSmp3WHZoREFYelB0blEvbithU1RR?=
 =?utf-8?B?dmNHNHp4d2NESkgrZDRoRTV2K0s0RmFyS3puNTYwUEM1NDZYREt4WFpUZmJl?=
 =?utf-8?B?QURUUmhKTWtETFpubk9LTXBrV1lJNHg2T2w1Nk9JKyt5YUsvOUptM0d1Q0lj?=
 =?utf-8?B?THZjK0hWOCtrUFJMYS9WN2labjZ5My9QemIvUlhUY3duanpLbG50WGRlQUlO?=
 =?utf-8?B?OWxkQ2RNT1dUbWF4Z2tsdFh3QW5KT0s2NDNxcDNqUTN1Z2t4WlRMbGdPSXFJ?=
 =?utf-8?B?U0lPbWpHUXpBYXFTQWpIT2hlZ25xcTJMd0FocDU1bStmWElOMkNHMTEyZzJD?=
 =?utf-8?B?OEFFN0w4QStDUkhLMlRpQUlyd2pXNElHVTNheHpTcW9vQ0d5bkliWWRTYzlm?=
 =?utf-8?B?MGE2N2ltSDJUaFVSNHdlYVFlVEgxaWFYaEVOUmR3SWh2eTJteDA5Q29abWlF?=
 =?utf-8?B?YmQ4YlVmTk5Vc083YVIzblhCekxwVm1mNkk3WXBjcmZ1SlN5MFdFc3VNbldx?=
 =?utf-8?B?RVRmS1lRR1dLdU5qb015emR4bjRpY2tYVVRDeGZkcnRNaFdxbEUxK29VUytG?=
 =?utf-8?B?a1o5MTVvZmZ4RTdpLzh2U3djSEgwa3lKNEZ3bXAyL3dFeW1uVmljeGlWWEN1?=
 =?utf-8?B?OFlmL3JVNGZ1bnZPQXNuUEZvYmZnMmlaWkh6TVU5RmhISUthWGZEWnhaSFo3?=
 =?utf-8?B?TDd4RlF6eTJPWmMzVUhjUmZwTXhIa3hxbW01SXRVa3B0OVp2aDBZazg0em5N?=
 =?utf-8?B?UDI5T3JzSm56SjZianVxR1ExT0ZEbWRTYXEwZFlaZ2ZJem92aUdaQUM5ajhL?=
 =?utf-8?B?TWovN2hkZVlrQjNMNkdKUU9qQ1VCV01WWGdPR0tueUxwdUlKNzlaOExoeUZV?=
 =?utf-8?B?OS83VHQ4V1licGYrR21qSkt5Zzd5OXgybXZ5MEJnaVM3YzE3cVRFcUNOMUI0?=
 =?utf-8?B?ZS83MzNhNVR2TnRmSCtpZGJOdG1LOHBYWnNZc2FsZUZ2S2NoZ3dLZ2ZGM0VY?=
 =?utf-8?B?Q1oxb1B3a3RpNkNSL2lwRDM4L0x6TjdvTjljOHNXNlYvNDJVdUJFV2dGYXBN?=
 =?utf-8?B?WmRhcHJrZGZ4ekpZTzNjcVZxdTMxMlp0NWs5NExReTc4NVpMTzFCSC82R09I?=
 =?utf-8?B?cmxNMkcxbHQydFVEb2J0Y0RlaXZqeWVOVURrNmxCb1UvNEdBKzhJaDBqV0Fn?=
 =?utf-8?B?akZ6Tk9yS0o1UEd5MFN5SXlyTG12eVpnaU9UUjhxeWNWbk90N2MvazZpb1k2?=
 =?utf-8?B?MWk3VUIraUZJakhpMUwzSFVUQUZwcHFJdjVYSXRJSlQ1RkNBbGJtTEtSbUZk?=
 =?utf-8?B?UVpBUVE4dzYvaVdFNDRyYnNKdVVBWnE3bTdiNmNyeVp5WGVxTnhFdmZtWmdj?=
 =?utf-8?B?ZWF4TDlPeW44bXllWVZyNEJMWVMyKzBPNVRvRGJ6OTlUSElKUEJBdE9yZjdJ?=
 =?utf-8?B?RHBmNHlJYmJ1ZnFLQUsvQ0lWcGFWR29rcHIwZ0pwYTFoeGk4ak91QTQ2aTBL?=
 =?utf-8?B?c2g5VGV0ZHg4TFpkdXFMWkZvY3k3Mi82RG9uczZtVHZzS3Y3dVhRMVhiMHk3?=
 =?utf-8?B?ZXkrY2ZnOW5NbkxrTlFaUlZUZWRtajRpR3hrVkp1QzgxUXRRQXBXOFl0alFk?=
 =?utf-8?B?cmtvK2xZMVBTdUk3azdkVEhJS3J1MU0wK3E0RUdFK1pFQ2kyRDBLUEFFdXJo?=
 =?utf-8?B?a0FWVG8yUWc0VVh3cGtqa0JSL2NKQlFTMzZPNUwvNWlEbGEvWmFIQnJvNWJU?=
 =?utf-8?B?WUlFa01pc3d0Y1ZTcE5QNDRqZXlBRlFrc21LUkJSZ3lJZy8xRktyMnpibGU0?=
 =?utf-8?B?UzZvVFJBOXJlQWpqNHhjTXZZbXZYelVQbEt3eWt5ZHRIM2VNYlZTR1REOGIv?=
 =?utf-8?B?c05aUlk5cTJjZVBoeCtLTVhRRjdOMlhpcm1zU0ZDSkY0bTE3RGlVRU5GdkFZ?=
 =?utf-8?B?Wms4a2h6M2xkdlJ1ek5lMDZOS2hDU2o5SXlBVW9UaWFXSHY5SDdER3ZHSmta?=
 =?utf-8?Q?RLPN+UHpvdFsvnHZLF?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c71bb4d-b5df-4ee3-d0fd-08df568d6720
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:15:43.2173 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Uqcre2B6IHOdVJ1Pq1CSg5JZMfsmyFIvNlp5jEa9xdEFqgleNK1s9vDAXDk3n/Yq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7647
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



On 10-Dec-26 12:44 PM, Asad Kamal wrote:
> hwmon power1_input and power1_average return microwatts through an int,
> so values above 2147.48 W look like errors. Return the status separately
> and pass the value back through a u32.
> 
> Fixes: 757ba0790baf ("drm/amd/pm: use milliwatts for GPU power sensors")
> 
> Signed-off-by: Asad Kamal <asad.kamal@amd.com>

Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>

Thanks,
Lijo

> ---
>   drivers/gpu/drm/amd/pm/amdgpu_pm.c | 31 ++++++++++++++++++------------
>   1 file changed, 19 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> index 48c52ac0fc77..65be0ccc4bf1 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> @@ -3374,44 +3374,51 @@ static ssize_t amdgpu_hwmon_show_vddnb_label(struct device *dev,
>   }
>   
>   static int amdgpu_hwmon_get_power(struct device *dev,
> -				  enum amd_pp_sensors sensor)
> +				  enum amd_pp_sensors sensor, u32 *val)
>   {
>   	struct amdgpu_device *adev = dev_get_drvdata(dev);
>   	u32 query = 0;
>   	int r;
>   
> +	if (!val)
> +		return -EINVAL;
> +
>   	r = amdgpu_pm_get_sensor_generic(adev, sensor, (void *)&query);
>   	if (r)
>   		return r;
>   
>   	/* convert to microwatts */
> -	return query * 1000;
> +	*val = query * 1000;
> +
> +	return 0;
>   }
>   
>   static ssize_t amdgpu_hwmon_show_power_avg(struct device *dev,
>   					   struct device_attribute *attr,
>   					   char *buf)
>   {
> -	ssize_t val;
> +	u32 val;
> +	int r;
>   
> -	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER);
> -	if (val < 0)
> -		return val;
> +	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER, &val);
> +	if (r)
> +		return r;
>   
> -	return sysfs_emit(buf, "%zd\n", val);
> +	return sysfs_emit(buf, "%u\n", val);
>   }
>   
>   static ssize_t amdgpu_hwmon_show_power_input(struct device *dev,
>   					     struct device_attribute *attr,
>   					     char *buf)
>   {
> -	ssize_t val;
> +	u32 val;
> +	int r;
>   
> -	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER);
> -	if (val < 0)
> -		return val;
> +	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER, &val);
> +	if (r)
> +		return r;
>   
> -	return sysfs_emit(buf, "%zd\n", val);
> +	return sysfs_emit(buf, "%u\n", val);
>   }
>   
>   static ssize_t amdgpu_hwmon_show_power_cap_generic(struct device *dev,

