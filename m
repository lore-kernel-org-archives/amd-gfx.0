Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B262606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 12:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=cqf1avb0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CC7F10E4F0;
	Sat,  2 Jan 2027 12:27:30 +0000 (UTC)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C8B810E532
 for <amd-gfx@lists.freedesktop.org>; Sat,  2 Jan 2027 12:27:18 +0000 (UTC)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso3106213a12.3
 for <amd-gfx@lists.freedesktop.org>; Sat, 02 Jan 2027 04:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1798892838; x=1799497638; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YNmpgJK+KvbKDgLuw6qHmNqhVQzhqa5F/PVVmk216Dk=;
 b=cqf1avb0Simk+MVPspF/oJj3U1qhX6vZ9ZTQQbTZl5q5p9vTCIwMXJNKEoLvDkl9om
 GiSFZ1C/pZepBDJ7fFtiT1v6x7HoJ3O3NRYN3gT2MVmD9JHrQ1qsF6N4ndTRMCmYvOY+
 bdjentbP3y0x19F2Ytuxgt+40eXz6R9UwRJunSjk8oIUk9gcENuqmglw6q1trrbEFbyI
 F2182Ddd1VWwGwEI2gwusAcXzF39oGjUBQKo+viSNrlZBWPc/irlAHEF77NldGidAvHZ
 TSxqYZfc4ACKiuceA3VSEFyt+G8R1dK2hfOhZC+KHb2hFUJh7ec5vrWpjGWtCoUHRH6y
 Ey5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798892838; x=1799497638;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YNmpgJK+KvbKDgLuw6qHmNqhVQzhqa5F/PVVmk216Dk=;
 b=GORa7xOE84nxHH+bjf/uIyGeYV780xvWjHzOpt3Xxgwe/3s1bGFjX05iISUIoJhEy8
 ewJLwKbHo74vXHDGZ1y/HLxtVXyAV52Z+1wYMZM0ItlJQAige+lb2iBOxgNb/6QRqsD9
 6jEXF/K2QFjQEKaA4BMIj/GeJI188ahaDM4agBDRXpSyeq0AmBAl4OVNGXJagBUsMy2T
 //cHLvrpi4wrBy3Aw17gVS5O9b2L2Jy8fGteIyvn8/Deb3iVkCL9jCn2lyqdaMI1+3ma
 zgpWCXHequ66qeLTFZjt3OOu6RWyP0M9Bl/m2gcVA088c/R3pYlXYP1MVdHSnNCOWER0
 vPwg==
X-Gm-Message-State: AB4q+uHustUET89V60IygU8i6plK0mz8E2B0yq8fKNsYUuop+/LxWfdm
 l/OJOjN1ZrYcvn3/thQp4RPAElltaiBDzGKM4oNF6oAqA3izszQHf4coeIDPQ1Ohuf8=
X-Gm-Gg: AZFdTZcL7MSGKsBzCrPZbltlm1D1dJCcZZPNHu1bkPuAd0/PMMcPiPPqGMTqcTsXZSk
 lJ9J2MpFINeHsODh9YI3B5eZckOt8qjl5OiU6QtUX4dYAH7nzArpw6YfUBp0txRBFZpXgDlkQzN
 vQH6nd12AqjKsEVgbblQQ0o3d33YL+ml+SHjWTlqSzix9gw/7QdmhvyCLKTD7Fob45Awl31hKiV
 CAGNsFn8uuwmvhnn27IGF2+93DZ/khHlJBS3KXU+FLJOW0Mx7yodosr+4qmRrSGs0psAtUJggce
 LsDGWjSHjzIQaEJbLFRgImIdTtLqgOAG8uN2EFauNGILenqoOzxD5DKZW9n0caivNtLmptwr0b1
 JMr1dK7ETa+sNHWv/AmNGj+fClks2sQE/T+DmAiVvHCR+E6JEpk+LElu0vmOCRRgdtINvj17/Ra
 OC6hSPfWA4DSiwHiObioT69pY+FL6asxf0AxLMGKl/GAJsiG/jRuO5KqrUsJfCFmdh6+eX+yP9z
 IoyDcu2gVmfIoSXkoU/iIwEu3HRo9UNXnz9EPLznEebB6KbPkbMLGBfhz8Mnn4NrQFG3LlC1HCZ
 yvbpeBAvIOsZqTZRP+KQOqinx0F7CzvIWcYi85lqBz0qb9EMlBsHlxXFianuR5MMvV4BvJTNvaJ
 E7J/anbDhDYTf1YpQXIfChlJjLQ8ZNd7aTe2jzA0eKE1/dPQMdTd+kNgKezZzPA+mrNuEOSj72i
 aGCBI5SIJwH2CpX0Q=
X-Received: by 2002:a17:90b:1a8b:b0:3b9:bf5e:470 with SMTP id
 98e67ed59e1d1-3bbbb48d10fmr25651731a91.27.1798892837770; 
 Sat, 02 Jan 2027 04:27:17 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-8cc0-4416-d79e-6cd1.sta.dodo.net.au.
 [2403:4800:34cf:9200:8cc0:4416:d79e:6cd1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb719a2b06sm38457580a91.2.2027.01.02.04.27.14
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 02 Jan 2027 04:27:17 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 dri-devel@lists.freedesktop.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV
 before SMU 13
Date: Sat,  2 Jan 2027 23:27:09 +1100
Message-ID: <20270102122709.36296-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217052602.85177-1-8@tle.id.au>
References: <20261217052602.85177-1-8@tle.id.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

To close this thread: the problem is in the firmware of the machine, and
a firmware update makes it go away. Nothing needs to change in the
driver, and the prototype I posted on 17 December should be forgotten
along with the patch.

The machine is a Raptor Blackbird (POWER9, OPAL). It was on Raptor's
firmware release 2.00. With that release a restart does not reset the
PCIe slot: after a reboot with amdgpu bound, the card still has the
command register and the BARs that the previous kernel gave it, and the
MODE1 reset on init fails as in the logs earlier in this thread.

I went back to 2.00 and then to Raptor's 2.10 to check, with the same
card (RX 6600 XT), amdgpu bound at shutdown each time and no workaround
in user space:

- 2.00, with the prototype loaded: the card arrives as the previous
  kernel left it ("enabling device (0544 -> 0546)"), and the prototype
  then resets it through the bridge. I did not run the unmodified
  driver on 2.00 again; its failure there is what I reported in
  December.

- 2.10, with the unmodified driver: the card arrives reset ("enabling
  device (0140 -> 0142)"), the driver does no reset on init, and the
  card is posted as after a power-on. Two restarts of two.

- A firmware built from newer components than 2.10, with the unmodified
  driver: the same, three of three.

I have not found out which change between the two releases it is.

So this was never the driver's to fix, and I am sorry for the noise. For
anyone who finds this thread with the same symptom on an OpenPOWER
machine: update the firmware first.

Thanks for the review, which is what made me look further.

Trung
