Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBE4606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v/fO7+p0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 174151129E3;
	Wed, 16 Dec 2026 15:04:11 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012066.outbound.protection.outlook.com [52.101.48.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BCF910E982;
 Wed, 16 Dec 2026 15:04:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ldoDvJNXXxlYkfaqTGM8UfXwc9jYoxQfViJFGL4n0x3gKaTB1Gq7oG0wLjQ05Gz70djZUv1lJ5FBwR+7O9er4FZ7gP4gcMSdpZPQIjR7Hev4ldDRFAivYbQIhGqOzoATcvPqMM2x/fEGK2Xfo+JIiWpMvnbpROxLUq4q8cHzTVcM63DQasCmS5ArNN2T5+UFALj1sh+d9FWxYGHHBkOpd+rkQhbD8JHeaHNAQHum+X76UH39jPObonYVvsOX1Hl3f943CV3MzbriGebQ44SNgj4GY21Hkd7bT+dEkzsk+K2KgS3lGK80jtziFJ57m9/BUV+88u0Pe/1l+gLfZ4XmXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0cf1k+gIbUT2B5/BoV/8Zw/rMsHu7fUquN72Bsx1wZI=;
 b=mcJRYZXqxyrmTz5AD1/AsDy6aAqK/jyFyGptT8das+V28SYhDvst3twH+5t+LGc7KLQV1o23jifZanQ1ziT2HTj6/SC8nG4731u/+01vlFSZ2F2+luV1BeiO6t6uHAE+KsgpHtVZFeBtvKCNbZAijPolSfX/Wuib7RzJVkexoxIHxrB2Xng6IqbFLlHcIJC5oZKb7CziZB5CMLYO6vPSYqDX8Zk6nggPimcntF1v7ALLQ2cL+0KD3ahW53pgPL99YCgRV5yPzFeWSVDvdZtj2IAwMDoCxK7kEfDpPks7TRHWkHN9kCZabgHwr4iWaM9fJPhQ2geCiZ4Q336ztbLjvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0cf1k+gIbUT2B5/BoV/8Zw/rMsHu7fUquN72Bsx1wZI=;
 b=v/fO7+p0/e6JWFcXSYtZ12Tx2Mc5qSMt34PXxYArRlqvUkS7yCEZ/PGUtctI2zZEU33zi7mNzq9F0LlXYBuv6wb27O5fjWDW08WPzKGjZB19U5hzMX/2euy1L/o6KUvXWSTAPv7AxAXrYPU5qhmYXrqZUTAHtJc+VklRHpMV2lg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by MN0PR12MB5811.namprd12.prod.outlook.com (2603:10b6:208:377::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 15:03:58 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:03:57 +0000
Message-ID: <93545055-d94c-4ce4-99bf-133a5947f83e@amd.com>
Date: Wed, 16 Dec 2026 16:03:52 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on
 soft recovery
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Craig Andrews <candrews@integralblue.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 ZhenGuo Yin <zhenguo.yin@amd.com>
References: <bc507ca7-c9ac-437e-a568-ae9ca7215026@amd.com>
 <20261216022244.1472243-1-candrews@integralblue.com>
 <3067972a-2bfb-4732-ab26-f9e112fe2195@amd.com>
 <dc9cdec5911ff1ededd7ef83bde0001172d9fbdc.camel@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <dc9cdec5911ff1ededd7ef83bde0001172d9fbdc.camel@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0043.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::17) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|MN0PR12MB5811:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f03514f-1179-44b5-7942-08df5b85cf2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|6133799003|261021121427099003|261009223027099003|261022105027099003|3023799007|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: NG2UzN00arVNcs3PGJw5mpkXOXWgkAW2dnS9nM7aWfv/SMlSRMFzHEx6PheHeffX5xaaj+MMKDp4VBZCbUcUZv0t/26Kko5xMlp5fqNQFAZ3xI0IUZ1LQ4gQ+T0yFkVPnELfabw7IB1KRXGkd0BJ4O98IghqJQWH43JFdK0kj4hjLD1CHclbcGnNPbm7ksx9ne7n/bRNqBIl+cEwkreqILLURwNSsKENHmzlgbjb1EFimEkGd8Avq5BPbhbEEtvT3mtSTVxhqCD70Lp/XtPMMqSxCTx5pplKpQ3nbAy6fOeHxbzrNEYWCPajc1clYauFUiT1UHzUIgfpt+/AkIHCQgVXdlL+UJ/w7Xyb33/Rz7unt0Cyfik1adNXUt4uqy/8Hl6seXcu8o7ri6k1eV7TWki6aqBwE74HPdqv0ph2c9JtcQyoiT2OXAIzHtzaEXd5Edn8d+TY4CSdhyW3Vr0mor7K1SVdHMvrKL1+Iy5Q/aCEESCtRWEeTk+c5ips/e9Ge/+ew7EJsn1ElJwXMTwsCYZMQ+fSWZS9UiIDP3O4tf261mKwG08YIkte8OfPPNFdBic6rwCYfM2ZmJh8kw2KxZyKNvdKNiPk5PJXFUMpU61fH/Hfy9Wb0nqqOX9ir3HoLyewpGZpQKMVq39kORPUjNnE4bKp/CORwF/zIe9vjFg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261021121427099003)(261009223027099003)(261022105027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YVE2VEJZZ3U0TVdmVGVDcXNwVTdCbjhPNWJnc1JJT0FLRzFjYXlOWi9TTGJE?=
 =?utf-8?B?NFV5RU90MTZUbVZSMVVOY2xUQk45MEJVM01lRTcvd3oyNk9uNnY2MG83NVNp?=
 =?utf-8?B?aE1HVVo4aytIQVpHSStBY0puNTduMkVyNlFaVU5DdjBVTzl4S1J2MDhMQ1Bh?=
 =?utf-8?B?UmVOR3EwR3RkcUFvQ05iY2tnSGQ4UlB2ald1VFBUL3J4YkdKczRiY1dYMVBq?=
 =?utf-8?B?TVF3MTlHcUVWRXdBOHRSU1pnb1B6aExMU1BIMjF2aHoyY056Tys0UUNGNm1n?=
 =?utf-8?B?NGg3V1FmWU9tclM5dVBwYWhPQTdXa2I1NitHdHp0ZGdLK3N6NzQvK09uWFBJ?=
 =?utf-8?B?bHBBSTgxRkNaVHlJcEViN0Q2dGVpZkN4T2g5by9qdDhHNHJDVUlKc1NRVmRB?=
 =?utf-8?B?V0pLVEV6QURzWlFvRGUxQkpISGVKRkpwMnQwbUNoOGNiM2xlRWVqUlVjazI2?=
 =?utf-8?B?ektQakJzZTcyR3JiZjVYZi9samZzLzRpYXBvRGJkeGpQWjNTb2U5R2p6dlNi?=
 =?utf-8?B?RnJ1Rm1tOXhFT1VQUW92R2JoamxGY0VXaWxhcklvTnh0NWNOZVNBbUgxQ0xZ?=
 =?utf-8?B?bnFFZlF6cy94Y0hQMFNyQlRDU0xxUCtyN1BjK0VqZzBFT1NTOEI2NEcyVU1M?=
 =?utf-8?B?TWx4eng4UW5XNXhrL2tNOStrSjNGb1hWRTJES2FhR3FDbHoveVQyYkRJYjND?=
 =?utf-8?B?aGhwQW9JTmZzRFovTjhoOFVhdno3QTlQQUt6UFdyN3ZuL2w4RmVaM0V2WXZL?=
 =?utf-8?B?d3ViZ2pJc2J0UWM2QlhvUDFPR2pRbnVXUll3c0F2bkxsY0lEQUM4WmNYcWs5?=
 =?utf-8?B?cVkrRG4xdm5yNVA4YVErT28rMWs2VkgzNkU4R0hxMk9Nb083eVUxdCt4aVVJ?=
 =?utf-8?B?WTk1T0tEL0RDUnhqSXNabWhTOHU2RHJ3UVBFRml6bFBmMmwvZWkyZjFJWUVj?=
 =?utf-8?B?SUQ0R3llSWMxdTBxNGNLZTdFb203SjFCamVJMEVQbkZ4QWtKYTVhTFkrK1JS?=
 =?utf-8?B?TGI4cTd0RStCOGdEamtXR0VOUlV4NGVob0ZOY0QxZVlMWk5vSWNMR1ltZ0pD?=
 =?utf-8?B?c3g1MUhCeHA0dWZjbnRyOXRvbXZrZi9xWTdFRzV0ZDRzQkNjZWNqK3d5bnFx?=
 =?utf-8?B?WHhQL1BXZFhBay94ODdxQkpiNUkvRXcyWkJhL28rZzE1SDlVNmpvdHF5MSt1?=
 =?utf-8?B?QUVzaHZwY0Y3cWdFc01PSmdvcW1xeWdQYnZva3FkT2Nqb0lUZzNsZmZnSlRP?=
 =?utf-8?B?MGpTMmZQcVhkd1JaVzB4WGRWWmhJMTNLS2FrWU5QUEJsNUdtZUhkTWJURlFE?=
 =?utf-8?B?SmxZcGFxMTFZa0dVYk1QRjFPZlNmNGlaNys2ekdLa1RzMHZBL09HcE5Wd3cx?=
 =?utf-8?B?dGdtSUQ4Ry96dlBaS1ZrVGs2WW8ycDVIS0ljd3daNkFLbm1jaW9zU0dxaXJI?=
 =?utf-8?B?cGd1TnhoaFZ6ZFJXdCtUUFRsOU1JWWRuZUlYejVSejZ3eEJuNmZMQlF6d3V1?=
 =?utf-8?B?SkdoK09oWVZhWWs1YnVWclJvbXd3QWpJQU56cmdENFNpcy93Ni9FdGIzU0hS?=
 =?utf-8?B?MFRJOUFzZjdZWkliWTNhWXlkYTJMRWNjS2VOUXkwQWp5ZUlHVnZCU2NLdlhW?=
 =?utf-8?B?aHN3dHBuakthOURxYVQ1VVVoelYwVTVJMnlRZzRPeW44NE15VG5jclRKZU91?=
 =?utf-8?B?NkUrQ1FoZk8zcHBzVXFGYnVXcFNEYWFJenpRQ0o4WXJEZnkzTzN3U1hBOC90?=
 =?utf-8?B?Z1FEcDBXaWRLejh0R21MUTg0ay9IRXNWcVlqSExLaVF5SFQwKzRyRGNhSVB6?=
 =?utf-8?B?UnByMDVQRi9zQlZBNDFPblN3ejBhRUZsMW5wQytnd3liSHEyb0JxY0I5ZCt0?=
 =?utf-8?B?THlZd2dUTWpROGg4cFY3QlVYcEtSVndsbUxRajFDaGx4UDlFNktqSERVMGtW?=
 =?utf-8?B?ejdUa29sS21pcTcxdEpmZVdEWlE4aFlzMEpndTBDUEZFQ3hrMW1COEhGeUMy?=
 =?utf-8?B?Um51SVZ2OEtjak1uMmIwcFljT0IwVHB5OUdKME1Yd0crbU9VZ1lxRjV2bFBi?=
 =?utf-8?B?R1dUT2RCR3Y4UU9DM1ZjOHJiQUlTN01YWFp3ckpVOVpxK2ZWbUo2UG02M2FH?=
 =?utf-8?B?YkFNMWhxRS9jZ2xNWHJITkJmalMyblRpTDk0VUpvaS92YTlyck9leFBrY250?=
 =?utf-8?B?NXBNZmJjWU5lVVN1UjYxMEE5UlAwVjhMSFFPK0Q4T3RoN0V6ckU3cFBYWmhW?=
 =?utf-8?B?WjZqa1Awa2NqQjN6ak9wWmlDOXIyNEpoRjZ3bkVCQUh6bS92WXp1MStWd0NB?=
 =?utf-8?Q?KEMvNjf1K4kGDU2qD0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f03514f-1179-44b5-7942-08df5b85cf2d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:03:57.8158 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HiO5W6uMpXsjkIYB9O8GHN4JjEQbYvxL1JMZI91sX5lAxQTguSvemC5qgHGsTf2T
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5811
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 13:24, Timur Kristóf wrote:
> On Wed, 2026-12-16 at 13:07 +0100, Christian König wrote:
...
>>>> We also wanted to drop soft recovery and use queue recovery
>>>> instead
>>>> exactly because of such issues.
>>>
>>> For Polaris, gfx_v8_0 has no per-queue reset, so I assume that
>>> means
>>> a full GPU reset there. That would at least give the application
>>> VK_ERROR_DEVICE_LOST.
>> Timur worked on that but I'm not sure what the status is now.
> 
> Starting from Linux 7.3 on all GFX6-8 we now have soft reset (the
> naming not to be confused with soft recovery), which resets the GFX
> block without disturbing other blocks and without clearing VRAM.
> See amdgpu_device_ip_soft_reset()
> 
> (In theory, GFX7-8 could support queue reset but I couldn't get it to
> work reliably yet. In practice the soft reset works well enough.)
> 
> My 20 cents on the soft recovery is that now that we have a decent
> recovery method (other than full ASIC reset) on every GPU generation we
> should just remove the soft recovery because it's harmful. I say it's
> harmful because the kernel has no way of really knowing if it actually
> worked. So it can repeatedly fail and get into a loop of failed soft
> recoveries.

Agree completely.

>>
>> Queue reset is basically soft reset but instead of resetting just the
>> currently running waves until the fence in question signals with an
>> error we cancel everything submitted by the same VMID (e.g.
>> application).
> 
> You are mixing up soft reset vs. soft recovery here.
> soft recovery = kill all waves running under a given VMID

Not quite, the KMD stops sending wave kill commands as soon as it sees the blocked fence signaled.

So submissions from the same application behind the one killed can still execute normally.

The whole thing is just not very reliable and can crash badly, but we always knew that.

> queue reset = reset a single HW queue
> soft reset = reset an entire IP block

Yeah either of that should be the preferred solution I think.

Regards,
Christian.

> 
> Thanks & best regards,
> Timur

