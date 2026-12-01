Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A26606A334
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 15:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xEtoGGFS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D607610E4A5;
	Tue,  1 Dec 2026 15:19:58 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013061.outbound.protection.outlook.com
 [40.93.201.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4FD110E4A5
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 15:19:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nJ2wlE7libhGXfnUQlxaKe7nYgU/4n/V+CjT6X9l6f2BE2dtqmMrBOtXf4BFJ4XeI37EulYalHHnnezfOZPL2TL+6V3pLYpTa5EOyTN8THLx4RirR0ktzQwJXfhXEQxUP7vKMF8cX+Egd0K/OJsNMdjHn7Yt+XVYNQ8WRDsu40W5qCcoK21uv6TbMe4oThAQEXsb8Nsqm4zhB7vIWqIo77Lp5f+sB342sM9hiBa7z3m6RUBy6++4XKhcOUbuWR0RJ+DUUzuW4ZN608UV6Ge4DDCdrJwv2ZjWRUd8jYtHXfUhelnpA7SuSHvbbLWo1imR0w/dtyg39YUW2fVaT8J94w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E9jJqrpC4/hdoIxtc0Acw+O6wGRAZ/q/xszal9tdzi8=;
 b=uRHS3ZgKgfVXcFEbyCcayN9W2PkUhn4QueN6ldMIrg7mphclkVbH4xJODdP5lrzaekJqIpWrfSjtxyGzNq/6DVSfe3cShG2W2l1pG+hmSg0Gka5vnf9NFIau5R1ttJmnKtgp//d2LpU33h1GYf/dAFj0vPskJTtnFRwzNwOIIhwwCw5xjA47ShvbqA431lB5j8tTd+oPHxFcqW+3X3BD/zwQ3e31jNWYD0DNKL6MyizBjC1pkapGYBFZXe+GSPS8XlNK2t+KG2FazzFyF55GgpyaGJW6yLSqL6IiUEH2mF49ClfAr1ryHFLZ7SDmn8/M7il4N74fenQV+fqaS+RMHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E9jJqrpC4/hdoIxtc0Acw+O6wGRAZ/q/xszal9tdzi8=;
 b=xEtoGGFSKNGkLEfSmjo9ejr8Q5OU6U4gvRGzY/V7mhVParhs98oUF7i08RxNJtvW64jSr1sX1p4lbyHgVQuexb4YMrCM6CABtJWrz9LL0XcA+dbEPMRwe0KXEqJK4+XeNIPGwgcE9NyrhOjX6EV5H23CsHnER+fLVYKMfREmJ4M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by DM6PR12MB4073.namprd12.prod.outlook.com (2603:10b6:5:217::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:19:48 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:19:48 +0000
Message-ID: <1869e2d6-2af2-45dc-b67d-6994604587f1@amd.com>
Date: Tue, 1 Dec 2026 20:49:42 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
To: "Joshi, Mukul" <Mukul.Joshi@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: "Kuehling, Felix" <Felix.Kuehling@amd.com>,
 "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, Sashiko-bot <sashiko-bot@kernel.org>
References: <20261130204733.533769-1-mukul.joshi@amd.com>
 <a3d5651d-e516-4632-af07-8ae7a6a4a81a@amd.com>
 <PHXPR12MB9992563F038D52B99A4B0FC13CEE4D2@PHXPR12MB999256.namprd12.prod.outlook.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <PHXPR12MB9992563F038D52B99A4B0FC13CEE4D2@PHXPR12MB999256.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0026.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:17a::9) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|DM6PR12MB4073:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a302a3d-f12e-4d3d-bdd1-08df4fbe89ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|6133799003|4143699003|18002099003|22082099003|56012099006|10067099003|11063799006|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: xBdBKB4GQLsGldFtcgVDOykl4c7FEXoNtr2Ux5gEBZgA0dY6igkEMxn196QoCEcGaP2Fp/bnfrHlbLUpZIChX1ub4eLL8unF3rURYCXviSnYznUPDyq0REsh3UOIHDkZgT717lTdh7YU515u9I/62ePvzp/8i/eRgMRJ6335ZRr9h7bXuHqALVS6ewgnWvmmJat8YjHV+tK+9VtPITYMgQP4Yx0rX+b4IYbZooFnF3IIASDJvVBPJqKz/mOPRGvLk5gGxV7gqB7VztT74gS5liSOptKXmo1qIfXzMAKN0L6FVar6QAuRRUNtLHlJjonU8cg8n/GmPH0c83bFaNjUARdaliNMIVYtAPbGfeS5e101EBKHnx2mq3t/Q013UFUyJGfohYvss/+aTJBby7yHrnuN/GprpTbI7QXCT6EORS+qGuUS1G+aw8C55WQFb179pIbQT/08pDJAo+PTXcONWWFmCZAj2KumS05YUURpL8SaoQidKCBvIXy+pgjsskH/vJ9ItSzskqk11lkKBFWQ0KMafEYovSa2fvyvaP7g7zqH5khvKQzjfgLMpwXIQnO3KAyCqZx8I8fXUzXx1fXBsCb1vQWfVlPVVN56GV+AXRffBMLh5J4PU68DeEV6Ej+e9aYzvY1Tdevn17mBxDCScEzwJFnxCUBIz7BJPlAA36E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(6133799003)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NjNneDhuOGRKQXBtNzZ4VzhFdjcyV0tacmtHQkJoalhhem15R3hCZGR4MUdp?=
 =?utf-8?B?bURXcndPWkpzUjczSEFQY1AxRTk4cGpTM0FNUVdYbVNsRFhzZHRjWVIxYjgx?=
 =?utf-8?B?enhUK29kTGJUTkh0cjQ0ZHNLaW11VWRlSUMxQnJuWmtKaXQ4eHY4MFQxYUJN?=
 =?utf-8?B?SlRIV0Q1SmVYbVQzMHpKWTRMMW1pTGdSaUFDNm5oeUowTGczaitmbXRWbkF6?=
 =?utf-8?B?bUtrcm5FenhRcUNZaUlnSzJpSUxuSWZHMmRGK0VMQjFRcVB2cVU3ZC92bTBQ?=
 =?utf-8?B?MXNjLzQ3akRRdWVEbzBYMmxrNFJ0K0RhMG1UTnJsRVRzNEkrOHZUaWJYclN1?=
 =?utf-8?B?NmF2YWdybUlPVnl1dURmTEJTckFaclhJeEszSi9uVDhMYXpNUGRxN1dqUmhi?=
 =?utf-8?B?RTEzTXByTUpIKzNCRXc5Z1YwWnpPV3VwZllwY1A1Q3IwNTlIRmRvbEhhd29B?=
 =?utf-8?B?Y21mbDg4TURyL0hrUTAwbWxDdkNvdEt2Y2c5WStHWEUxV3QyQ2U3dkpSZGYw?=
 =?utf-8?B?MWYxUDlvblErQUtFeGRuSGQrdjBiZ1N6RlczZTdLMW5yWnEyT1lxcGVjcHky?=
 =?utf-8?B?WUtTL1M0UlV0QXV5MEZyTzd2NWIvdHJ5M1k3YkhDbUNpaFZBRmlEOThDMWpm?=
 =?utf-8?B?dXpUamIvM0tlRmxzd2lVQzczb1BhR1ZsdUduYVlWYXhOWHFPemphay9iY1py?=
 =?utf-8?B?OXh2OWZCUEVIQUcyK1duL3RyTWdOTzA2TkdORno0RWV3Rk1IeWRvdFVMeSs1?=
 =?utf-8?B?VmI2cnZKdzRhRXNtRnBNVUlpOWFkMlFsWDdBVFk2cXVMU0hlS2o1alBSWm5k?=
 =?utf-8?B?eUk1NjhzUzdYdjErb0F3a1lTcnZXWVA4U3lTUzV1TlZNSUVBKzdIRmlkSk1j?=
 =?utf-8?B?NElkS3VoN3FZRHVYbE1NWkFQTEtKUldJS1I2U25RKzBqRmVTUkZLNS8zT0di?=
 =?utf-8?B?a2hPVjBaREJSSmx0M2ZUMHY5UHgrZi9ncFpGUk5KNzhwaElZVHdPY3Z3dDVE?=
 =?utf-8?B?V3dURWZ3SklDckxkTXc0RnFzV0JxMDV3bFVoSjhRZTFkM1VYWlczNjhOL2dT?=
 =?utf-8?B?OWd1WUQxUkFpemQvUFZ5WE9JNmtWVFhjOFBrTmE1K0tNV3BKcnhjNHBCUVls?=
 =?utf-8?B?Z2lNekFYRUFTN0l0RGlINVZzaTF3TlFTQUNXcGpFeHBqcTNmL2NhN3hvVmU3?=
 =?utf-8?B?SytRYUduRzNITGF0ZXdKTDQ4TjRpMnZmRFkwVjlyWU5xd1BmQUFjWjk0TjMw?=
 =?utf-8?B?ZWJWRmVkd1MwdE02SnRVbHdobXRneFhCa1oxOVN5M1U1VmloRklhaWVINHAw?=
 =?utf-8?B?Uys4ekFRTkVVa1BDYWRQcktzMURaVHBuM1pxVG5oRGtzdkloYnZWNFVzRDQ3?=
 =?utf-8?B?c2xBbTRLNFQzaklEem9QRzNFbHlUeVVXS0xWOGZERXkrdUw5dXZGYWNNMmZh?=
 =?utf-8?B?TWFGcUxZTzJ3OGpJYno3bXdsa01vTy9oaGI2RnZjanpES2l6bDdLOG1vTURG?=
 =?utf-8?B?Nm5vT0tqVUxiMHJWU29ZY3M0RGowODRnK3YrWkNZcHN1YVgxeEpmTTVaeHNp?=
 =?utf-8?B?aTFyQUt0dXlpUStENUMrQVRDRithUW5hekFIcEVOQ1pJbzJ3TmZDSjdzWVBL?=
 =?utf-8?B?ZkhHZUpLTm42Qm5qcCsxeUpFRytIcG1ha21sdjBtc1I5SWt3L0J2R0JFZ0tw?=
 =?utf-8?B?cFR3ZnJEbDlwR2JMcjY1M2poNjdjSXUyTHloQkNaNmM2MXZZWHg5UzdrU1Qr?=
 =?utf-8?B?N25DVVRJTlJhMVJ6Q0JwemdPRndYaFNWMFdOcEd2Y2hwU3UwWnRRWG4xVEEy?=
 =?utf-8?B?VVRvaFJSZ2drUjhsaDYzUks0VG93TTVybmVEZFpMMU1lYkZmY2h1SlhSbXFw?=
 =?utf-8?B?d1JiVnB0a1c0SXZMZkpNdUZxSE5IdEFGSm9Obk91Mzlad3FoSnlvcWpmTTlE?=
 =?utf-8?B?Unp1a3FtR1pqRDRnbElvWktPU0p6MXd1WUFFeE5DRGRZbEc3ZUtGTkVqVDgx?=
 =?utf-8?B?aDJ4cFNuZ0dMV2drZU9ZVlpyT3NwWlhEME1MejNzU2xIMytFbE9neXZnL3Jn?=
 =?utf-8?B?K0N0Sk43Ym9acXpMQ0VEK1gxS09LczZhM0E0NzVHYVRDeVp2TVZDZXVmQm1F?=
 =?utf-8?B?NjlBaVlEcXB5c3RrNFk4aW41ZkJ0em9PNWdUb294MHhSWE5Ec0FIa2xpOVgv?=
 =?utf-8?B?TVlSclM3a0NaMk0yNWU1THJldWJYNGJmOWU2ZTJibzlTVmQvRTk5eGdLd0J6?=
 =?utf-8?B?bUl0Sng5TnFBVWcrTFpsQkZsVzdMUW9oa1g3ckFNbEtIeEg2ei9HVmo4T0h6?=
 =?utf-8?Q?svX3bDHqi/rXs5DlYa?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a302a3d-f12e-4d3d-bdd1-08df4fbe89ab
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:19:48.3696 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PM4Zv/oA+InDChvAArtYOffESPJrlPhvFHyEo7WfKlz4qyFIAXxk10eB7bMh2n1C
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4073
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



On 01-Dec-26 8:40 PM, Joshi, Mukul wrote:
> AMD General
> 
>> -----Original Message-----
>> From: Lazar, Lijo <Lijo.Lazar@amd.com>
>> Sent: Monday, November 30, 2026 10:23 PM
>> To: Joshi, Mukul <Mukul.Joshi@amd.com>; amd-gfx@lists.freedesktop.org
>> Cc: Kuehling, Felix <Felix.Kuehling@amd.com>; Kasiviswanathan, Harish
>> <Harish.Kasiviswanathan@amd.com>; Yang, Philip <Philip.Yang@amd.com>;
>> Sashiko-bot <sashiko-bot@kernel.org>
>> Subject: Re: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
>> integrity check
>>
>>
>>
>> On 01-Dec-26 2:13 AM, Mukul Joshi wrote:
>>> AMDGPU_UALINK_ACCEL_STATE_ERROR sorts above every configured state,
>> so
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
>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 19
>> ++++++++++++++++---
>>>    1 file changed, 16 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>>> index 0982d8455b0c..6d675c318952 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>>> @@ -1169,17 +1169,30 @@ static int __check_local_vpod_integrity(struct
>> amdgpu_device *adev)
>>>                      continue;
>>>
>>>              peer_info = peer_adev->ualink.info;
>>> +           accel_id = peer_info->ppod.accel_id;
>>> +           /* An errored peer's accel_id may have failed validation, in
>>> +            * which case its vPod membership is unknown: treat it as a
>>> +            * member.
>>> +            */
>>> +           if (peer_info->accel_state ==
>> AMDGPU_UALINK_ACCEL_STATE_ERROR) {
>>
>> I don't think anything can be inferred from an accel id in error state.
>> It could be part of a different vpod altogether. It's better to just skip it.
>>
> I would prefer to let the administrators know that there is something wrong in your config rather than silently ignore/skip that
> Accelerator.
> Unfortunately, failing the VPOD config with an errored accelerator is the cleanest way to let administrator know that
> something is wrong in the configuration.
> 
> I agree that if accel_id > = 256 would fail the VPOD config for another VPOD but I don't see how to avoid that.
> 

The notification is already there when an accelerator is put to error state.

Thanks,
Lijo


> Regards,
> Mukul
> 
> 
>> Thanks,
>> Lijo
>>
>>> +                   if (accel_id >= AMDGPU_UALINK_ACCEL_MAX ||
>>> +                       test_bit(accel_id, info->vpod.active_accel_bits)) {
>>> +                           dev_warn(adev->dev,
>>> +                                    "UALINK: integrity fail: errored peer
>> accel_id=%u is or may be a vpod member\n",
>>> +                                    accel_id);
>>> +                           return -EINVAL;
>>> +                   }
>>> +                   continue;
>>> +           }
>>>              /* peer device ppod not configured */
>>>              if (peer_info->accel_state <
>>>                  AMDGPU_UALINK_ACCEL_STATE_PPOD_CONFIGURED) {
>>>                      dev_info(adev->dev,
>>>                               "UALINK: integrity EAGAIN: peer accel_id=%u
>> not ppod-configured (accel_state=%d)\n",
>>> -                            peer_info->ppod.accel_id,
>>> -                            peer_info->accel_state);
>>> +                            accel_id, peer_info->accel_state);
>>>                      return -EAGAIN;
>>>              }
>>>
>>> -           accel_id = peer_info->ppod.accel_id;
>>>              if (!test_bit(accel_id, info->vpod.active_accel_bits))
>>>                      continue;
>>>              /* peer device vpod not configured */
> 

