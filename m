Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001863;
	b=sm+Or9kbeVvA22rlD1U6QYr5KvTz1WI2g+mOYbPnLyFcWvb8SpLeVRoAvVT9BVEnqEE+
	 DeelUZSbQLfYb0FvCrRhizKa7QRIzbPSak7cGysTrBjDy06WIEdhKRWTLkZTUXk29opAT
	 QxG+7WcZFXFOmui5fdud5SYXxKKUyHp5g8g74ALqUbw6iUD+HkFf/OxmTNdz8+0vd1AzG
	 uFNqJcLGsljziHoM2/O7vua8RuWSX2OmpPLEkCQCHZ8IyeslsiXDrqD1copsQRcptI/n6
	 wl7usIX31AYoZg8LawL450/HHv6NMy91+LOieacadJj1VaN4he/+eKDEtRXeER3uBIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001863;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=8F2+gLe9zy+QebINUwuQy//TQFPJqYp3vnd5V6eJFGY=;
	b=KS2KOqMOKWV0L8olx+AVeeM4fSCtI9qLeeuPRzISWtS7fetHPTX0KWJGZmGMcLmCUsdd
	 +AEb5QmKRmin+8mAml2PHiXuPzHIiFmpG20bV/1alT3vlW6mHKLxmmiKGiXoPERLMDvzs
	 c2p43cntqV7Ub0ry0jDR2nu8mWVVXX2/q3GZ4HJHYkeb6VeGE5Q9EBIk5W9mQTI+AUq84
	 WL/zjRaYMkTQEnwg9dxhSroNOHNYQHiFe4qHUqRpWshtcMDEsGWk4Xi46/DQCGs4Gcve8
	 Mi7Q5OrRc0sXEO237MCpf01pFStnrGggREFwNO7YcuBbs995VUF4j/camxfZhLFWGfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gp518G33;
	arc=none smtp.remote-ip=91.218.175.214
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D29606A32E
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 15:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D29606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gp518G33
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=8F2+gLe9zy+QebINUwuQy//TQFPJqYp3vnd5V6eJFGY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797001860; v=1; x=1797606660;
 b=Gp518G33qwycUXrEO+RCox/BlGPzG2vzQlwQhdF5ZM9G5OVt9CLdxvnVOsj27J4wHCNm8NJA
 hZsNjUc7M4Arv+UIe7qqM+2YDbIADiyJLOIf0eKJcq9+tgkeo3lNuQsxV9Q9lf2iP8c5M3FPLFE
 GTvMEfvOZE1S1X/TvkgIWO7Y=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2467407ed95f3306;
	Fri, 11 Dec 2026 15:11:00 +0000
X-Mizu-Trace-ID: 2467407ed95f3306
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso10778e87.0
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 07:11:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRTmfYpXATSZnYHG7r+6ZUoz++W+LvvUr1Wh8pyu9zOZOSglL20oGGI6uxH402Yr3IIbd4RjM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHdn2n9cgpst10c7lGI9dWNlx/c245dxXs1Iwf13+WqvKuZPzdc
	tboal2qs8QOdIf+65oDAC8GG3ZQbtoNNLJ5HdMrE6RKwdwruHUAHEAou3Pe3ku1lza77w2S00l9
	Mr4TZS6n46CWwhEtC76kbt8DGLSMsAXxdp7tz9axc
X-Received: by 2002:a05:6512:2313:b0:5c0:7c6e:4559 with SMTP id
 2adb3069b0e04-5c50dbc1e74mr48601e87.9.1797001859440; Fri, 11 Dec 2026
 07:10:59 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
In-Reply-To: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 11 Dec 2026 15:10:23 +0000
X-Gmail-Original-Message-ID: <CA+EHjTycw=0y6vkOCpDVJe94DgH866MBBp13TmHcFn=VzDoKfA@mail.gmail.com>
X-Gm-Features: Aa3M54rysfK5cTNT3aUslPSMGGWtO9F5ds5IxqJ7c17kq1NUFfFLgCey4p2-YnQ
Message-ID: <CA+EHjTycw=0y6vkOCpDVJe94DgH866MBBp13TmHcFn=VzDoKfA@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] KVM: arm64: Require RAS support and fix guest
 RAS/MTE state
To: sesame_h@qq.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Cornelia Huck <cohuck@redhat.com>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
	Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, stable@vger.kernel.org, 
	Minhang Zhang <zhangminhang@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

Hi Minhang,

On Fri, 11 Dec 2026 at 06:32, Minhang Zhang via B4 Relay
<devnull+sesame_h.qq.com@kernel.org> wrote:
>
> This revision retains Marc Zyngier's Kconfig replacement for the two
> RAS patches from v3, and adds a separate guest-only VDISR_EL2 discard
> fix. Marc's authorship and original commit message are preserved in
> patch 1.
>
> Patch 2 discards deferred error state when FEAT_RAS is hidden from the
> VM: it skips saving VDISR_EL2 on exit and explicitly writes zero on the
> next entry. The condition is limited to guest contexts because nVHE
> uses the same helpers for the host. The userspace register interface
> and vSError injection are unchanged.
>
> Patch 3 is the existing MTE_frac fix, unchanged, with Fuad Tabba's
> Reviewed-by retained. The three patches address separate changes.

Tested on QEMU VHE, nVHE and pKVM, with a test that reads DISR_EL1
back after an exit, on FVP with MTE but without asynchronous tag
faults, by restoring ID_AA64PFR1_EL1 on a VM without MTE , and by
disabling ARM64_RAS_EXTN in a config with KVM enabled.

For the series:
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
