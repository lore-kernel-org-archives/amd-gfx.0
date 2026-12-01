Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535A1606A336
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 16:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WM8LKWkF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDCCB10FA6C;
	Tue,  1 Dec 2026 16:01:14 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012062.outbound.protection.outlook.com
 [40.93.195.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E64EE10FA6F
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 16:01:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XC+avuHmhzBxJDqZ4NbQHHpNj+OwFiP9SACreA+/jq2g/m1+ihXwQXmbouzmZ3Dvpu878dB4PjNBDIDy88mdB2vCW47dTTb5VCueb8CF4bpkRy0/fyXFY+WifqKk2eSrjxQMGXXh2c1ltYTb8oeAgPHBaXfaW36jvZp7QIEN84s0ix//CZioemfD76K0VhZFOfZdSyUBXsGH+yKzTuWS/3PI1CfTvK2iEzhP26MI7VGin5+MwHjh1oHpnqhTubc+JmpkJIAxGzl2RGLTqDDrnLEuo1oOcn52mpV6PbBWXAGMLveu7C9AexIcdPCsPl4opdVWkh3VsduUeODw3DmJDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gx72e9CjjF9nslyusY5xqHe2vJEoYwz8I4SCLzvVWPs=;
 b=ZOCNdx/N2y/MnamjoMRcrYfsWfhbYKtMGIx0o4ap2soZjMz7bNv+C++uW79AIs8zlvhutcQ3vo1QKNnpXHks+0Iy7rW6xBOMw/ROr7l7mwNJWelhZwINMY761I94ZM1xUkumCfJq8Ps9Z0S+OkmgnTcaGuO97T3IX4FF4AphrM9vA6jXtn77TxnDhRGYb29jK+StUPEEl/AKWKqwt39s0/QN1STU8UJ/IvILTgaZOY+IgkTBJ/tuNGJC/iwFGiDjeDWbcnJnAI/+9ATEwPphr7ZgCsi+jDqOIOoFoV4DsKi7+SH+DrDHnz4DUojUPgbLfLeJvT08X2tVqfjR/T8WGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gx72e9CjjF9nslyusY5xqHe2vJEoYwz8I4SCLzvVWPs=;
 b=WM8LKWkFYGf8ed+9tguqZXdopXJu+z5bk1QzPMyomjQzQh0YitbLVxeEiuy6PhUKl8w+iEtWCSrCrnT6TBd/caYwj18o75UPEfXQ/WI4vfzvaA/wXFBTSiN6fc/2eVy2heH4DKhS6hTweYfn/8kDxGOtFLr0wYnoKK7Jx32s/iM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by SA1PR12MB7271.namprd12.prod.outlook.com (2603:10b6:806:2b8::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:00:58 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 16:00:57 +0000
Message-ID: <f4357bd9-b6b9-43c7-9341-434d2f41f940@amd.com>
Date: Tue, 1 Dec 2026 11:00:55 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
To: "Lazar, Lijo" <lijo.lazar@amd.com>, Mukul Joshi <mukul.joshi@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: Harish.Kasiviswanathan@amd.com, philip.yang@amd.com,
 Sashiko-bot <sashiko-bot@kernel.org>
References: <20261130204733.533769-1-mukul.joshi@amd.com>
 <a3d5651d-e516-4632-af07-8ae7a6a4a81a@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <a3d5651d-e516-4632-af07-8ae7a6a4a81a@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQBPR01CA0151.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:7e::9) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|SA1PR12MB7271:EE_
X-MS-Office365-Filtering-Correlation-Id: 777794ae-a620-474b-9cd3-08df4fc448e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|6133799003|18002099003|22082099003|10067099003|56012099006|261028144727099003|11063799006|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 5IY30fkAHpQ7JiMwsZie4ZWob0fnTVCVylQxiHwsWcN9RY13n3v3Ed54vUoQTRT3wPm4dVlHIwaLYAHbWkUxiZUzqv29FtK8KScGldHVoyVj/tP/S4ErhPY8h3878yo+GnZ6ZH3tVHsazGI1WBRCDe2ht7ymcekyvaBn5y8YapO5O3oIrdLVcWdMIBbChKR4fOKvSNwxP+TxWyCA97JLhG4cr/ztIzqd5Z5+RIB644/0R0zSRFcBJBWbH0rpEihDTyGZHgqztZk8DI2/7lkBbKZHxtyxrcxzjlWagkdyZ2Tg8usA9SA3YdJDfPDxuZrezyclHn4zoP4td764+je7XGvU8DLN7gRN3DB23u6GHFGZ2KL0Sytryb7Hl0NJojLYB11PyOjg9kjppddn3M3A9u0EOLia0ysDuKwoHGKJUhENfJM5v1KWaNssO0GMUi+tucGUuHLO7hFg2qmFIAkBDrl00ZsGuyLBjBSAFKDpVLXuPbsAIwtFKEchZE/GQjWhieEAa3rqsvsW9Fj+TCXfihKOpvGYmeHaa+602Pz3R0T7q0T1xC7nvqwCDNkWfx3frTgGUEmLCx1mjqpmIo7EivFUaSes+Zw4bcbq1KNNMf+xYsjF9Pl+yfsukY1+/z61vQyilRYj7WfIbjhaJOQp5W0aGSXgq1Wm3BRzO6W4a1Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(11063799006)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZnBXd3cvNHFaY1ZxNDlVbDFaN3JSb2ZCdk5GOTJBcmtlZGpvcjdHWnBCQmhm?=
 =?utf-8?B?UE9PYklPL3R1Z1dDbU5YRlF4UlEwdEg3NkMwSHE0Y1IzdTR0ZUpsQ2pmd2dx?=
 =?utf-8?B?SU5OSXE3R2t1WFhkWnlkVmhqQjlpTyt4SWFiWFhLcXEzNFVjSkZQRVlwanp1?=
 =?utf-8?B?NmlEZldXbVo2Skh5T0tBRkc2cnlBRmNoWDZ0aU9mZmd2enBHcVlBNDhteUZL?=
 =?utf-8?B?TUVOclJ0bHRrU1pBMmFXanRmakJQNmVzSm43dDg3TXh0cklVWTFieHFtUkIw?=
 =?utf-8?B?c2hOQ2Y2UUEza2NzYTl5R0VkWmtNQ1BFYlF0T0hwbWMydDA1S2djSUphaU1u?=
 =?utf-8?B?Y09oQ3F2Yzg0b3F0bml2QjNLUFNCQXphcFJmT09IVkZtZng4ZEVHa3F6WHU5?=
 =?utf-8?B?QnlGWjF0dit6em5Sb1h0NjNEbHpja1Vsc0JQSkg4ZEdPVkl4cC9NL0dXdGY0?=
 =?utf-8?B?TTNhVTJQWjBqdGxlYWgwYlNHNVJDQ3M3c1A2MEpnQk1qSCttZ2pyQmFqaHhx?=
 =?utf-8?B?Mzl3NE0xcHJ3c0JZVVdaZStSRFdoZ0J4ZytaU2VjYlNOU05ic1NlaFZlNWl2?=
 =?utf-8?B?YlBRZEtHVTk3T3RRcTdiV3FBQUptSldaeTZWWERXZ0I2aVNVOTZmK3BWemlw?=
 =?utf-8?B?L0FOT1NjcjJxYkYzZEdVc0FuWWwvTXREQmczV1o0OGp4enBZd21tN3VJK3Rj?=
 =?utf-8?B?Y3BHVFVkbVQvV1htMW9zNTdITDgyWCs3QVpuYythZytKVDdMWWVRNWJybk5y?=
 =?utf-8?B?SnQ1eldaVFh1Rk16SFh2emFFcG5zR3picnBXYnc4Z2kvdG9yZnhiMGhZc0tE?=
 =?utf-8?B?SXRMbEx5NU5rSFNNa1RJTzBJRmp1TlgyTG45cGRCaXNybThtOG1QVXB3aGtk?=
 =?utf-8?B?WnVOZ1loaG9IMVZ0YzdWRkJzcjc1L3pIU00rSHdrUFRiZVpSN29ibEdDWFRB?=
 =?utf-8?B?cDNzTTAzWlZ1cXhiOHFuYjJOT0d0UG1Kdy9Rd0NPYTA3SUpINDh3bmFSZjhx?=
 =?utf-8?B?RVVvMk1EV1RBWUxSTGw5Z0NldWZweVJaMjcrWHhOaE83cFYxUm5ZVkNUTUpY?=
 =?utf-8?B?eDB1WG8xYnNJRFlpRDFGSjdYdkRodnBmT0dYM2p6K0t0NGRmbDVIMVVTSU1H?=
 =?utf-8?B?eEg0b2dkamplUE42UVd2ck50UjB6RFJRUHptdnFXRTBDRTNjeWdPVzVFR2oy?=
 =?utf-8?B?UjZ0NGl3NHhsV3kvWDYzcGxCeFVlQWRYdjRLMExmeDE4TGVNckVPT1k3Zy9P?=
 =?utf-8?B?NjJEUE4zbFlwMEVMREpSTlg3K21HSzZZMXozQTRUczYxbExPOTh4TU84NUpk?=
 =?utf-8?B?YTlxNFdQdXNIUldJYmxGOXM5dTJLUkhyUTRGK0g3amZwQ2VGWGl5S2VWZDNw?=
 =?utf-8?B?c0tTZHAzay9IdjJ2TGZHWnU2RG1hQjZsbDJXcXFKa0hmanM4cnRPWWFCSURi?=
 =?utf-8?B?Z1pRTUdhNTBWcFB4MEdTV2c1eFZ4ZEFCekdwZ1N0bEg0WnVoRC8ycmprcU0x?=
 =?utf-8?B?aWFzR2o2TzdoeHRDVkFZS3F6VUpMNkgrbXFIazgwcW52Ty9JdjFGSGM3aHM4?=
 =?utf-8?B?VU50YnZjUkRvM2lJaGpFUEVRYUZLS2NpdmxWcXduZWxqUmtIL1dzQ3lVa2hE?=
 =?utf-8?B?UlBDNnpiT3hrUitPeTl0S1VxTFRNMHhqRCtnOTl1V1dZNXBGSDdnVEhFdnc2?=
 =?utf-8?B?ancrT29LZXg0bkY0cU5EckcyTUtlUkdTTEhXU2FKYWxzY3k3dDZ0WlBmN2Y5?=
 =?utf-8?B?MDhnYXVvZ3Zzc0E0MDFYNmt6SUFFSGJzUWoxZVVxMnBZdGVMNU9BSzFmVGlV?=
 =?utf-8?B?T2xLanRPd2hvekFuT3FwN3dtNFdrbnJEUTBGdk8yZGx4T3V1YUV6cHhMVVVm?=
 =?utf-8?B?VDR4QVVOQ0psQlB6TmZ5cUNiczE0cHdTNnlGUnF0SUVySHBkSHpyUVZDU1hv?=
 =?utf-8?B?OVRUMmNkWDZhRC9ueGpqM3FhaFMxTVRDVTN6YmJteDZOd2NoL0txQS9ZNlVQ?=
 =?utf-8?B?NmFqK1FqVW9MbVNUS1htb2tTSVZiNWMzQVZEdHkyaGxsQmgrMHRZN2FVbU1T?=
 =?utf-8?B?TkZIZjVHQ1hyZ1ZXcWdYdlVhenlTUzNJdE9yMzV3QkQrOTlVNGRkVDBOSDEr?=
 =?utf-8?B?SmFZUzQxeUNsUkpxUlJ0dlBUZHdtdjhUUld3RTc3TkJmcjJGbGFXbDRuWE9Z?=
 =?utf-8?B?Q01VWCsrSFZOa2tZRmdRMlgyUGRqMithN2NVZGhKYlU4a1g2QnA2NVlwU01q?=
 =?utf-8?B?VHh0S0NPWi9DQlNrSjJsSklLNTNBQ2U0Y0FYeTAxQ2paSTlxK3p1VExyVlpF?=
 =?utf-8?Q?eh6KuJESWGz/HDQ/dE?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 777794ae-a620-474b-9cd3-08df4fc448e4
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:00:56.8282 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G+nj40RemAH4nMJqMhPhm+JtMDx7ZftzEsWvAbCzbgk/M2kqIdHnJ/wHdpJ+yNXHC56KqkfG5TEDPN6tNK2Rsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7271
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


On 2026-11-30 22:22, Lazar, Lijo wrote:
>
>
> On 01-Dec-26 2:13 AM, Mukul Joshi wrote:
>> AMDGPU_UALINK_ACCEL_STATE_ERROR sorts above every configured state, so
>> a local peer in the error state passes both the "pPod configured" and
>> "vPod configured" checks in __check_local_vpod_integrity() and is
>> treated as a healthy vPod member. The local vPod is then activated
>> around an accelerator that cannot participate.
>>
>> The error state is also entered when __check_ppod_info() fails on a
>> configuration that already includes vPod information. Such a peer
>> never reaches PPOD_CONFIGURED, and its accel_id is unvalidated
>> firmware data that is used to index vpod.active_accel_bits without a
>> bounds check.
>>
>> Check for the error state first, before any other state check. Fail
>> the integrity check if the errored peer is a member of this vPod, and
>> skip it otherwise. If its accel_id is out of range, its membership
>> cannot be determined, so treat it as a member and fail the check
>> rather than risk activating the vPod without it.
>>
>> Fixes: 448a35158bee ("drm/amdgpu: Assign accel state based on ASP 
>> config")
>> Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
>> Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
>> ---
>> v1->v2:
>> - Ensure invalid accel_id peer fail VPOD activation.
>>
>> v2->v3:
>> - Check error state before PPOD_CONFIGURED check.
>>
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 19 ++++++++++++++++---
>>   1 file changed, 16 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c 
>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>> index 0982d8455b0c..6d675c318952 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>> @@ -1169,17 +1169,30 @@ static int 
>> __check_local_vpod_integrity(struct amdgpu_device *adev)
>>               continue;
>>             peer_info = peer_adev->ualink.info;
>> +        accel_id = peer_info->ppod.accel_id;
>> +        /* An errored peer's accel_id may have failed validation, in
>> +         * which case its vPod membership is unknown: treat it as a
>> +         * member.
>> +         */
>> +        if (peer_info->accel_state == 
>> AMDGPU_UALINK_ACCEL_STATE_ERROR) {
>
> I don't think anything can be inferred from an accel id in error 
> state. It could be part of a different vpod altogether. It's better to 
> just skip it.

We also fail if any GPU is not at least in PPOD CONFIGURED state just 
below. Failing if any GPU is in an error state would be consistent with 
that. We require that the PPOD is correctly configured for all GPUs 
before we allow any VPOD to be enabled.

If we don't like that requirement, we can relax it. But that's outside 
the scope of this patch.

Regards,
   Felix


>
> Thanks,
> Lijo
>
>> +            if (accel_id >= AMDGPU_UALINK_ACCEL_MAX ||
>> +                test_bit(accel_id, info->vpod.active_accel_bits)) {
>> +                dev_warn(adev->dev,
>> +                     "UALINK: integrity fail: errored peer 
>> accel_id=%u is or may be a vpod member\n",
>> +                     accel_id);
>> +                return -EINVAL;
>> +            }
>> +            continue;
>> +        }
>>           /* peer device ppod not configured */
>>           if (peer_info->accel_state <
>>               AMDGPU_UALINK_ACCEL_STATE_PPOD_CONFIGURED) {
>>               dev_info(adev->dev,
>>                    "UALINK: integrity EAGAIN: peer accel_id=%u not 
>> ppod-configured (accel_state=%d)\n",
>> -                 peer_info->ppod.accel_id,
>> -                 peer_info->accel_state);
>> +                 accel_id, peer_info->accel_state);
>>               return -EAGAIN;
>>           }
>>   -        accel_id = peer_info->ppod.accel_id;
>>           if (!test_bit(accel_id, info->vpod.active_accel_bits))
>>               continue;
>>           /* peer device vpod not configured */
>
