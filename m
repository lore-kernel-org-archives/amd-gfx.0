Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF10606A325
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GXqQKekf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 274F910E722;
	Sun, 20 Dec 2026 11:04:30 +0000 (UTC)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 031B410F2EB
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 00:06:46 +0000 (UTC)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f048bc09d7so30105ad.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797638806; x=1798243606;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
 b=GXqQKekf2ZrvEU0mFogBeRwrXWcVoVMSqxEUvBu7BBx1eI8w+eneDgL9NQZhF8Rtzx
 w0OW9HP4IDgi2RnXKkjO/0u/Q9y3OCXungePHotXEmqaUM5glnyzT23sWnqw6maaBvXj
 y9Fo6ub9dpLUO61NZAn2DZs5eBFzatYMjkfAqV15N42yMmmhST0B9UTh4KwjA8wB3sJb
 IqazQxTO6qk0ds0jK7E2z+4EWokDazraljZ3jkkL+xeuTG6dwPEb6tec80f1L73oE8wk
 paPSb+jq33IWBnmeG9SQsg/5nSWJSZkaTZ3vdgLD4kkjirDBiv+r86mCjp/sci/9qJ6q
 HDbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797638806; x=1798243606;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
 b=JLFV+xekFuEps+8JINHx2I9YmzPrdceFVtno9D/CKekyudiq+J7btPBfOTGJV1uWWW
 k1CklKRUhnd9wWpVyJL/bJoRpPoLq6KrERZsQIKI2v8fEzZtCf53YCzhI6AOl1f3Mu24
 fMWH0Q0ByHSx8LQYd7bOYu+SIL2N0GkgFem0qRx72iokiTuA79cG3MRCBoVqsgytD1ms
 s0qBDTJ32ch37BMfNT1S1ZRKu1lt6aE8kedT4xsv5Ts3xN0+MIpMC1ad1J04ZLMw7M/H
 ZROxkODahHFiY8mjjCkvjDGvG2x81or80xNi8G3j/2iMSIlmBOZ5rTCY8QbsFVwonqG9
 +7Ag==
X-Gm-Message-State: AB4q+uHWSv8G1fIhnKxf7wr9fZ2cCLZUpVtgeutID7x/t6qFQwTmYbEJ
 WRjUDq7plu7AaLyqa//ucaUbI/VibKJ3DYtK4REW25+b+FR+rJZL8YudRim+f8mBJg==
X-Gm-Gg: AZFdTZdKll47H9l3w8vUM1Ji3UxxUT0kcxFW99dy0nqKhcclRFi+MH8uWergeVl4ll0
 /ZLG+RpVRbN9LkdQguFZxL2AY4sHPbG/1NrFiRvfCD6VSblDuWs5uhs11JeF0ueTcMzhVEgYAWt
 cMtCg1E9q5jylmUn0Cabd4reZyM01Mpi4VSbeo4vd8mwkNSRf5jYmsEhcj3wHU3/2HYSLyTf7+5
 iOGNYNFsLa9jrwGviPu1hr+gpl8tCwGDtWFDxCLgDgchDcNu8lqjSxtHGrTrIYVEvHgtElzK2Ri
 a4zNp59bWCIM7A8S2wUkgNT774Mn7dsGLZtxxE5n87TgQokmchXE1fig5SUb/2XtDCo4lMBNDcR
 6i2XC7I2zfo/FFH6zlSyj00+FSS+Vig2tFD5OW1ji62IZa5Li8Jdbt6Pbz4TLbANksIWw9EgaF3
 XUvKkAjUiC3GEHaZ7SUWHGYiQdeT/ivbLe/FOkj4GOQzZn4X2BwM69zBVbujX6cUDrAku+fzdLE
 bRGxayMD+rkJReQh2SM9IdeQTheH4kLvVwTQFL1kcrBWifYcsp8WEEQwmmXxvaQmjdyaSE4jl/P
 PIHKid5CfEMMB9mE29++BPzoZR6/m9CSqi9qXh/B6MLyawpphetz4o4XSfo3OfinQIMNyYLvWOg
 VUQrz7S7LxtRV
X-Received: by 2002:a17:902:ef09:b0:2f1:b88d:c4a7 with SMTP id
 d9443c01a7336-2f5858606a3mr943815ad.33.1797638805966; 
 Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com.
 [34.105.13.176]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b086e607sm337062a91.7.2026.12.18.16.06.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:42 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-scsi@vger.kernel.org, 
 liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
 Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
 Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
 Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pasha Tatashin <tatashin@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>,
 Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
Message-ID: <20261219000622.GA2160699.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-4-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-4-dmatlack@google.com>
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:28 +0000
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 21:53:49 +0000, David Matlack wrote:
> Read the configuration space header saved by the PCI core with
> pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
> instead of reading pci_dev.saved_config_space[] directly.
>
> The PCI core is changing how it stores a device's saved configuration
> space, and saved_config_space[] is going away.
>
> No functional change intended.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>
