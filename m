Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B4F606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 16:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n2PpnEgW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAEA410FAA7;
	Tue,  1 Dec 2026 16:38:23 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012038.outbound.protection.outlook.com [52.101.48.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E79610FAAF
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 16:38:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gKxVaEKn8Z7wVUYzUNCuimdsXbV80bS2YGhOxoWx65CZigbWsRcprRrLb0NnGTs/kT3z3ITpmBe25/L9r3YHajk20/ztOu58+by+PW2F9Focotfher9IVZSfqeMy1aTNk7dzXjhfMxYQL4b8dlwysTJCn084y6JJMvaryu9P3zzIpY28FpABwZHKNhRi5caZ78V8TK3Zw/N8hn5VQvrUtT/genRQcdDwaUFD7I0CjGigH5jJbnEuIRCn6BiKhBynaHEgkOttwhEmR7jkGd2GDroPvcMlTRVMCfGah7THgsER8tiGA5ElM/PvsTyEgvl5ZWrZTslI3QpuE5FnusWh7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y8Xkx5+51/xdnv6JL0sYwAlPxLFxT3AG0KziEporp2g=;
 b=JKRaCyCZIVc6pVD/d794ERlbDywwG4xGX5QspdRC3mitoFrW2ebjr7tV3HVKvLfhMH8AcQKlSqtPJISrD7WKIbDj8vSagQTG5EXDMneJoJFH4lObXlsrMVviCVl5REy//cD787KwybGnPHQjSD3qM74KMfus++mTgOk1rQoFWEDiptt81PzuVVnMU1JK07njewFboe7QVHaeh4RgaI0X/TsT3YXsnkPePqXiMBOiAO/G1AUf3SiQTNPWrBB0b/eRCaTa3rK142Z/lyrVJQc2a3QIPkT8t2V/KRPGyahbgTlhDzDSGWDfVdkPNLJ66WXp3lDhUbfeL8M85+O+WUnU8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y8Xkx5+51/xdnv6JL0sYwAlPxLFxT3AG0KziEporp2g=;
 b=n2PpnEgWjATAJyOWcm0dSICQqlzPC5JmtOdO/SDwuJlWke2gUXSZfaAeiQQWVbcy+8zgJbRlsb5UNGBve6jYiWVeMbVUszChtsFIkmeqffjo7096kr2EEAHz45STs6xNOPyTu8zwTzr5SNqkuoVSpiGGA14rVEKq41/7MK8zy8k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by SJ0PR12MB6902.namprd12.prod.outlook.com (2603:10b6:a03:484::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:38:12 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 16:38:12 +0000
Message-ID: <cb703f7b-cf10-4738-8b04-f6f0c26271b3@amd.com>
Date: Tue, 1 Dec 2026 22:08:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
To: "Kuehling, Felix" <felix.kuehling@amd.com>,
 Mukul Joshi <mukul.joshi@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Harish.Kasiviswanathan@amd.com, philip.yang@amd.com,
 Sashiko-bot <sashiko-bot@kernel.org>
References: <20261130204733.533769-1-mukul.joshi@amd.com>
 <a3d5651d-e516-4632-af07-8ae7a6a4a81a@amd.com>
 <f4357bd9-b6b9-43c7-9341-434d2f41f940@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <f4357bd9-b6b9-43c7-9341-434d2f41f940@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0120.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::9) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|SJ0PR12MB6902:EE_
X-MS-Office365-Filtering-Correlation-Id: 44d91224-2405-40b4-26f3-08df4fc97d79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|6133799003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: wTeliIRiPa4s2LvjUsUdFZvw6ko5noCYCMXJqVtZCvP4KEds6mpZyrbJCOWRvIHEz7vcP/QWkJdfqRW7IxAbpbKfftBK/sERhFGf7oA+ESuDdsE839cHdpe91zu+mFTTebnCl6Io9fuTVYBKIkmxqUvGw6hLR/ZBvdNto+52pD8SADv2HL0dsGnogCR6q2qbIclcHBj7aBqLG0d+Scqnpv7wwxr37J8TJWOFmKgHH3yONkJ2Wd6b7QT4Ueow7wvcVSuzmlSR/qUebFfFg4jgwyCxou5e7sjF2mSUumNY6Cbo7ucEgtTdM+Px21Hun0Mhl9tJRlePAjELK34dlEfydfLfkCgZMUOoyIXy1PpoMd9HUGpxbK+P0YMD/cBrUjidDkwwkuLHugGQaN9gFD4vmmuRl8fmoO4EX0eR2Z7rSLZexayvDsJQ/xLshDKvCZUfBmlEuAMYdW92jTnd7MUqD1typPyVz8/n/8C+xfM6LnTZNQb91osGdD6NcdKspPlUhqQjvf53k+bXSD/lWg+lgkMNc+d+d/a7PTZJ8AGLEcD8yR9amWeF63ZYhRWHpsrtOILgKqQeFZm+FmrS1110RGS/IWjB+XKSApN3vzQngKJG6YoG1DEQeIdilDZr/+KFah4WeXUy4BE/DHfOEHFuhP460zy1i5hDfNcHVzT88w8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c01qaEVEdUdqMWNhV1dYdnc2Qjk3S1NxMkMvU0t4KytjcHZIMHVsMVlTT0w5?=
 =?utf-8?B?bTQ4S3JHdjMzU1crcmlEbThKOTVpbndubFk0WjVnZlFRRHZaVWw2NTdjNTlj?=
 =?utf-8?B?NHIxd2dPMkFZUEZtMUsrQWFrYkRjMWtqTFFWb25OeFpYZjN5enVNSm5VQ016?=
 =?utf-8?B?STZyclBlZWVkWnd3dDRYeVl4WHkrMVgySWd3WkZvYi9hNnRRQ3NRME80VG8w?=
 =?utf-8?B?K0h5N3VnYVM1bTh0Y0xKVkZqQWhFRWgzbFZzbVp1d0NsWS9Tc2lETlUrbjcx?=
 =?utf-8?B?Z2M4ckhQK3hNM1dUT05hZi9nYVJLb1Y2alBudkM5UVplMDE0VitiQkRvK0xk?=
 =?utf-8?B?SWYvOGtocWFZRW5TcXZpMXdHemxZRlFPajRlSVJLelNjU0hFeW83UHdTR1NN?=
 =?utf-8?B?aG9ESWNpamxER0pVTngzSmE3Z3E0NkZqMVp3bkNzTXBJeTVjaGpEZHM1dTY1?=
 =?utf-8?B?cmE3aTlISVVtYlpnaWxDZVpNcjJPK3dFRVIvdm43MFFQRSt2dzVXTm1hVU9z?=
 =?utf-8?B?aWd5RGNEV1NFbGNjeDB5K2dFbjJMcFJzK0ptV3k3b1BmejRHWDIzdXJYMXNo?=
 =?utf-8?B?Y1JXeGt2cE1zSkRobXM2V1ltUEVCZ2w4ZnVBU3dWY3JLYTlUVkJKY2YyZ0lt?=
 =?utf-8?B?N2hWZVFxMVRQd09NNEVBSm5mbnAwMXhSTXR6QXBVTmNJRDE0bEp4NGlKT1dm?=
 =?utf-8?B?VEhxL09PcDJmRmhwN0dERk1tWlZleXZBT0xpQW9uSGdoaXE2a3JDaHh5MVJz?=
 =?utf-8?B?czlmL0ljM2lrR0xUaU51bUkvVTJwazNmTUZGYU84T0VhdDdKSVVzVHovOW1l?=
 =?utf-8?B?Ym5YNWVaa2ptakxIbFFtR0R4T2NhM1JPSjJieXhFRk5TTEc2V2s3cHVaTTZD?=
 =?utf-8?B?Zll1K0ZTVFJ5dlRabnRNRFR6R1pwWDJOOFNNSVF1eTRCZWZPeitlWkhxekJv?=
 =?utf-8?B?dkFUbDZ5WktGOTBiWjFJZUkreERLZS9leU84dHRkdkFyQ2dzclpXdEJGWGN6?=
 =?utf-8?B?emduMC9yVXc4dmQwUlpkc29NdG0xRXF3Rm02K2MzOGhZSkFQZWlPbTl1VXZT?=
 =?utf-8?B?RWtncjdWZEF5Y21zaU4wYjFYQ3hqMWM0YUNlMHNJR3loNXY1ZzBHayt1dloy?=
 =?utf-8?B?MUJ4Nys4YXIvdk9SZmQxNkNHSXU2b2QveWtlUXBxcDJrNFJEcW5rVnJsc0RU?=
 =?utf-8?B?REZscEFnTDFNQmIwMWcwelF4Y1lNbnpmNXZ1ZThHNzdmRGJwcG5MTzQxTmM1?=
 =?utf-8?B?L2VtVlFkUElJK1ozZXA1Ym9PNGUzSWxKYmkra3lYbWcvS2xrTWhoTXd2RVMy?=
 =?utf-8?B?OUNXSHJRd1E0WUVGN2llUlB3WlZPdW5uTHZzdnhwTDBmdUtsdkZ4Wi8xVDFR?=
 =?utf-8?B?ZEFnVnM4cFMxOGdoano5Si8yNVFZR3FESVVwUExoamdxemxCdzBGTkt2Q3h4?=
 =?utf-8?B?MXlqaG1yZXE4Q3B4T2dEeUZ5eDM2b1R6YldjQXZBRW9Mdk4yM1UvYVZ3OFBB?=
 =?utf-8?B?QjBlVmlPcm5FMnF4TWdZeVN0ekU3ckxNaGI0bTlLUlkycDF0emluS2VwaVYw?=
 =?utf-8?B?bXpNNXBUSml6MW85a3ByVjR4Q0pIMnBmeU15ZWc4bXdoK0hCOHBTWmE0elIr?=
 =?utf-8?B?T1hlK2tDdGRYamlFTzg2cnlYeFlNUy9wZGhyTjdnMm5xYnlSdko4YU1zUG1F?=
 =?utf-8?B?cHNQVGNWZGxaR1hGdTZvbzY0YmhiQU5GSFVIUGNiaVUyVTNnSU0yT2M1ZkV3?=
 =?utf-8?B?Z25CQVlQKzhTZlZjS3dNdk95UjR6VVhiZzVrNjVBWkJmWG1CNVgrdVdLd2NF?=
 =?utf-8?B?b1d5MjhISkZjQkZoUk9OckRzcTU3UTlGd1FrVWlxQk5TU24vemhvZUdYcXhR?=
 =?utf-8?B?SGZMN3A4V2lLYmJjRVRmMDhqcGs1VTJhbGYzK01lYTk2STgzbjl5a0JZdkcx?=
 =?utf-8?B?U0RlbjJIMXlYbUtLQlArK1RTdW0vek9wVWo2WkltSGFJdVpxL1FsWkZ4aTJZ?=
 =?utf-8?B?OUtkdkpkN2FXQndpYmRnZlg4Vm1za2IwU1NjSWNNSUpTV3NZQTFQM3IwSjVy?=
 =?utf-8?B?T0lya0R0UzVhbGJ5TkNXc3NhVXFZRjhrSFR5VVE2R00xNS8rUDV2WEpkb2hV?=
 =?utf-8?B?T0JVOTE1TVA4WkpLMWErdHhMbzEvSnVaa1dYaGZLSnB2cGRpOGp4aEFpY0dr?=
 =?utf-8?B?Z200c0F0ek1NVDV3WEFLTFkzcFlUYXk0QUxYU0pyS0FJOTNKSjlxZ25uZzAz?=
 =?utf-8?B?a3crTlRaa0tRUUZCMHp5dXRmUVBhSXlOOU4xQUZjMkx5ZWtrd256OHN5Zks5?=
 =?utf-8?Q?93Bwh+R6LeSYMLyLlK?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44d91224-2405-40b4-26f3-08df4fc97d79
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:38:12.4277 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SU8Tnqeikm2ESEoG+6HAxIRiuI6BHABB1rPRkEz/ei4NBxEa0X1xBn9KjaJZii9o
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6902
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



On 01-Dec-26 9:30 PM, Kuehling, Felix wrote:
> 
> On 2026-11-30 22:22, Lazar, Lijo wrote:
>>
>>
>> On 01-Dec-26 2:13 AM, Mukul Joshi wrote:
>>> AMDGPU_UALINK_ACCEL_STATE_ERROR sorts above every configured state, so
>>> a local peer in the error state passes both the "pPod configured" and
>>> "vPod configured" checks in __check_local_vpod_integrity() and is
>>> treated as a healthy vPod member. The local vPod is then activated
>>> around an accelerator that cannot participate.
>>>
>>> The error state is also entered when __check_ppod_info() fails on a
>>> configuration that already includes vPod information. Such a peer
>>> never reaches PPOD_CONFIGURED, and its accel_id is unvalidated
>>> firmware data that is used to index vpod.active_accel_bits without a
>>> bounds check.
>>>
>>> Check for the error state first, before any other state check. Fail
>>> the integrity check if the errored peer is a member of this vPod, and
>>> skip it otherwise. If its accel_id is out of range, its membership
>>> cannot be determined, so treat it as a member and fail the check
>>> rather than risk activating the vPod without it.
>>>
>>> Fixes: 448a35158bee ("drm/amdgpu: Assign accel state based on ASP 
>>> config")
>>> Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
>>> Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
>>> ---
>>> v1->v2:
>>> - Ensure invalid accel_id peer fail VPOD activation.
>>>
>>> v2->v3:
>>> - Check error state before PPOD_CONFIGURED check.
>>>
>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 19 ++++++++++++++++---
>>>   1 file changed, 16 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/ 
>>> gpu/drm/amd/amdgpu/amdgpu_ualink.c
>>> index 0982d8455b0c..6d675c318952 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>>> @@ -1169,17 +1169,30 @@ static int 
>>> __check_local_vpod_integrity(struct amdgpu_device *adev)
>>>               continue;
>>>             peer_info = peer_adev->ualink.info;
>>> +        accel_id = peer_info->ppod.accel_id;
>>> +        /* An errored peer's accel_id may have failed validation, in
>>> +         * which case its vPod membership is unknown: treat it as a
>>> +         * member.
>>> +         */
>>> +        if (peer_info->accel_state == 
>>> AMDGPU_UALINK_ACCEL_STATE_ERROR) {
>>
>> I don't think anything can be inferred from an accel id in error 
>> state. It could be part of a different vpod altogether. It's better to 
>> just skip it.
> 
> We also fail if any GPU is not at least in PPOD CONFIGURED state just 
> below. Failing if any GPU is in an error state would be consistent with 
> that. We require that the PPOD is correctly configured for all GPUs 
> before we allow any VPOD to be enabled.
> 

For any GPU not having PPOD configured is not considered a real error. 
It's tried again later.

The checked conditions in this code -
A device not having a valid accelerator id. This should be a PPOD 
admissibility check and not part of VPOD integrity check.

The second check - Trying to exclude a device in error state which is 
part of vpod and in error state.

The error could have happened while trying to remove that device (in 
update config handler). I think that also shouldn't be in vpod integrity 
check.

Thanks,
Lijo


> If we don't like that requirement, we can relax it. But that's outside 
> the scope of this patch.
> 
> Regards,
>    Felix
> 
> 
>>
>> Thanks,
>> Lijo
>>
>>> +            if (accel_id >= AMDGPU_UALINK_ACCEL_MAX ||
>>> +                test_bit(accel_id, info->vpod.active_accel_bits)) {
>>> +                dev_warn(adev->dev,
>>> +                     "UALINK: integrity fail: errored peer 
>>> accel_id=%u is or may be a vpod member\n",
>>> +                     accel_id);
>>> +                return -EINVAL;
>>> +            }
>>> +            continue;
>>> +        }
>>>           /* peer device ppod not configured */
>>>           if (peer_info->accel_state <
>>>               AMDGPU_UALINK_ACCEL_STATE_PPOD_CONFIGURED) {
>>>               dev_info(adev->dev,
>>>                    "UALINK: integrity EAGAIN: peer accel_id=%u not 
>>> ppod-configured (accel_state=%d)\n",
>>> -                 peer_info->ppod.accel_id,
>>> -                 peer_info->accel_state);
>>> +                 accel_id, peer_info->accel_state);
>>>               return -EAGAIN;
>>>           }
>>>   -        accel_id = peer_info->ppod.accel_id;
>>>           if (!test_bit(accel_id, info->vpod.active_accel_bits))
>>>               continue;
>>>           /* peer device vpod not configured */
>>

