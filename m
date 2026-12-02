Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206147;
	b=lPY9G3JJT2HwFzAUvVMdyw99bhRs+gZ+ZqlqH7z2XVCUKKqeBTtDUObJN/LKnakT4HtI
	 LAPCgH+fBTRbwLibwbV8JFFcO/AIB339jRhUW5aGtioAdSG9tGuI2CLjCMP0QykAOYzQW
	 8pHK+zETRdBWGNWjDVD9p8RcSxrojuj7RtUTE+yrfEEs9l6dwsKsrIg0MwerBSafYt9fe
	 Q1/0sLqSeVDsMk7o9j4QPwESn0NTQXF1fY7gEEIWGBbO3ISIjnbc3Lu2SQWqEvQxJnN6q
	 DQBKS++c6Bp6MPct2eX/6kouMjlPui/xOrywesLg9UDs3t5/+HgUFV3Plx3EvIw0p9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=xGvNCs5GGdmCBJRQubBErC9fmGyWu98RqOXH7MRcR/E=;
	b=i5/YgNFz9Atw7SLBGja/93BlGZNCeDHfaZvp8FHHKuPgqNlve19Pon6sxRR4xy+yyyW5
	 WMeUNPj4GGgA5DpaaVv915CLOFiNn6Nd2B6OTYzAaBS9Zv9Y5llaDqQ4jyrCEL3YqIzGL
	 KuK2V3gL5SEdVv6POHw/YGR2ULh6CFRoOxo9nk0+GIU/v0+1OqxFRStd9VyPKK3yJj5Bv
	 REJOG9Pw5roLIq6W5OdN4iyyOhVDf3X0OZK8cgxOCZZuCB5BjWMAwvks08gNg+7nwAlgo
	 ksnepTU6wXMyAYMOKrrCjxL9h/SmvNpkIAMPfbcsEiHwzaC2A29zfRCiXZOiwN7ZxGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=NLtPb432;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A297E606A333
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 10:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A297E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=NLtPb432
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12271719f8f.2
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 02:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206145; x=1796810945; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xGvNCs5GGdmCBJRQubBErC9fmGyWu98RqOXH7MRcR/E=;
        b=NLtPb4320zwKAnK4lPH6HV+swgGHPXcRBKUS16NmZInfnoZghXQb0OikMTtbM0G8BF
         flSQWocOvAYJOJvY6YBuST5DKJf9Lj5QfFXMLvB9AJMtj11/tns6ThqC66jFRUdsuGHF
         X48v9tmc3cgnpkhyGOg6eIyUpUR6yHlxaQBku5azaVZlWKsJ0omw6F26BCDAnPKLLOB6
         Dmkf0o/XIwf0qzbHhymhtoo22aXOsIdLzwzYr/1UEDxjfI9Zf6IEdEHd0BQ98sDdJz8P
         yUyP75fvxAJydJDNVJdb4DtYzhXv09Yr/P0Sx+oo7OrC+OI9ZdH3+mCl95D+7Qs/RxrK
         v0vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206145; x=1796810945;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xGvNCs5GGdmCBJRQubBErC9fmGyWu98RqOXH7MRcR/E=;
        b=VmbsiFR0xTlAAR8R7Gc7sdfquFRuYkrfjvNm+FmKUMbnFSWNDzjMoir1XvK+++vTAR
         Hc3dQImO6tA1bnWPMwFsG5anpeZ9CfgXtAjeyw/ncfovHhmH5KQRNIg/RanowPHx4inT
         w0yWr7rb3e68ppHLoN6+AHKc4iUr5wTfIA+3ZyRNSzxAOHTWY5G1CShasKn/nvI6pLOj
         QW/ouaPb53fRBmPvGk4t0V6NW4mRalEwUpYf5yRiL1lYQNmZqM9YA3xFRMRI++x0G6o0
         AbW/XjfNOzNZJ4IsnQb2tjHc+vGa4TnQWGIU8g1R7Dl83ErcawwmSQpG1Eg1qliH7spz
         TN7g==
X-Forwarded-Encrypted: i=1; AL+hErFrRsmrjvLnZwUKdU6gfKBaYXGmfj9XW7ysmapBljasTcg0qnFOycVA6TWdrEss+ucubSsF2bc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+DSz95hey16a1fDfazMTA5CQN33IMlqh2CFyQeZUNyOAu96Ee3
	6Y1PnlcuHW5DVwsBtyEADLjYCcqG2LtbKvxyOGXmWS0BLw94pnke8MvUviVvAI+HSSInZkaE7N0
	dZDkq2HSKgQ==
X-Gm-Gg: AZFdTZe8tI6i+Iy7RjAU14pm8bkvcEfNyKQEyUtckg4B2Z5Y5Es+NuYpz3zi/Sf58ab
	fiw0DVOv+78vROl10vO56TMhyhfVtf92InfInJ5i8JKAD90GgyAuZnE1UT/3XZzAObe4ZbsnEmk
	aq0sZzQl2OOh+Elese8kUKD/T3MVBqGezLzhFFPu3meS/dijRDpJzeGKwet3m3XzlXrRUaQiixl
	bE+IRAbnnSzBINS5OnWSxBMeqrUtIBSzM3Hdp7utPR8SrTuW+Z0r3PAYoXyB6bAKihCJxS9aJnf
	CoWMpF6vBosFqcKdjW2DjJyz+U0wYOT3ovFIq1F3zGeLTfL5Jg/QBsh2ZVZuqztITpLtEYHeg5z
	dCTxWhoRh3yMg9Q+NfEDq4W5lJUMHzIAzXF2gr9k7bE5umKN/l95wX6fQ+3WYzH5w1UmZt7sbv7
	BO2TYkXKGIv/9nk1hbIzEQH9rdhREFbUnX8dDGMHDEU1mHDHpo4l6cZf7KX71YyV5HjvGzK2QbD
	6JfxXUZZbOkt5jaMd6R+IbsHC+2C2exFuBHrv/GCKfbjp6KOCBrNvCp2dhjU1vb9gdZu1EwXWly
	sLj70Y6Tn30cS6mCvMo=
X-Received: by 2002:a05:6000:4a15:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4abb2168f46mr77786177f8f.9.1796206144904;
        Wed, 02 Dec 2026 02:09:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm64336435f8f.46.2026.12.02.02.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:04 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v4 0/5] KVM: arm64: nv: Fix AT emulation for nested
 virtualization
Date: Wed, 02 Dec 2026 13:08:55 +0300
Message-Id: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWM3QrCMAyFX2Xk2sgsqwVfRUTaNHP1IkqzFWHs3
 W39uQl8Oed8KyjnxAqnboXMJWl6SIVh1wFNXm6MKVYG05vjoR6UgjNlg2W4KktEGp1lY53rbYS
 6emYe0+tjPF++rEu4M81N0xrBK2PIXmhqr59w/xe2GLbtDd37CVyaAAAA
X-Change-ID: 20261202-nv-tcr2-v4_send-cf75e257705d
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0

This series fixes 3 issues found by our formal analysis at Pereq and
two extra bugs that were found during the review process.

* VMs were potentially using the TCR2 bits which weren't intended for
  them.
* It turns out that guests could write to the TCR2 bits even when those
  bits are "hidden".
* The VMID wasn't handled correctly.  Roll over could happen before or
  during the AT execution leading to invalid results.
* Sashiko pointed out that we need to test ->last_vcpu_ran
* Also ensure that ->pending_unmap isn't set

I'm not totally sure the rules of when to CC stable.  I included it on
the first three but I didn't include it on the last two.  Commit
94d0e5980d67 ("arm/arm64: KVM: Perform local TLB invalidation when
multiplexing vcpus on a single CPU") is basically the same as patch 4
and didn't Cc stable.

NOTE: My AI review process says that AT is still not safe under
PREEMPT_RT but I'm really trying to focus on Pereq bugs and I'm spending
a lot of time fixing other bugs.  So I'm going to leave that for later.

Changes in v4:
Version 4 adds two new patches at the end.  The rest are unchanged.

Changes in v3:
In v2 patches 2 and 3 added traps to prevent writes to hidden TCR2
bits.  Marc didn't like this approach and to be honest, the patch
had other issues as well.  Marc suggested that we load load
PIR/PIRE0/POR unconditionally instead and that's the approach here
in patch 2.

The other thing is that I have been trying to improve my review
process so I ended up fixing a bug handling POR_EL0 in __kvm_at_s1e01_fast().
That fix is now merged into patch 1 since it feels very related and
it gets backported to the same kernel.

Changes in v2:
1) Sashiko pointed out that we need to restore the original TCR2
   bits at the end of the AT command.
2) Clean up based on Marc's feedback.
3) Trap the writes to the TCR2 registers (normal and nested)

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      KVM: arm64: nv: Fix AT emulation for TCR2_EL1
      KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
      KVM: arm64: nv: Check ->last_vcpu_ran in __kvm_at_s1e01_fast()
      KVM: arm64: nv: Check for pending unmaps in AT fast path

 arch/arm64/kvm/at.c                        | 66 +++++++++++++++++++++++++++---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 40 +++++++++++++-----
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c         | 15 ++++---
 3 files changed, 101 insertions(+), 20 deletions(-)
---
base-commit: 5a7235e9adff42aa043ac9473dbeb0354dca0967
change-id: 20261202-nv-tcr2-v4_send-cf75e257705d

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

