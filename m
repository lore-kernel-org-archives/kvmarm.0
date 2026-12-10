Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900810;
	b=cxi15CbbjHJOpuUQK8Xw1HVqM4aOCXIK5yEwI5MMxisY7FHGZ/TqbwKEqB0PnX9opG+P
	 6AbC9BGJzUSiKM0n+5w15MCdTievwDorhcV7aJCxXNnlUsXEXYgmVfY/9NbfU7f/F5yd0
	 dcndowqNVHrmzMny891IqAmbGNS0OvUF4Rwm5BaoiSPAgOYF2ldARRyqw9UJqZ1QMuJVV
	 NIj4Z1REjMt5oUVlr0p8S2AXZVLeweuyYtyMyBvc79eyvNZbOveEJG7Mt09CUC3LSnxoh
	 9yyxBrY4W9ArCObIcxJaexk7jeJKMhTWmUomxHjrv4HpIZelm6DHHR2vyDzZ+Vsic8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900810;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=wol1yh3N3C1l/hmks7+Dzw4FkNz05K7OkEk2//24TZs=;
	b=mZHzYvlsBr3ZNTThXrH1WFJCXey6of1AWxQhwaceLzRrBvcY11445OkxcDJR02JTRjgW
	 mKF5Z6lSzQTk16hdC5oGuP9jdmaa3lrptz9Z8TmYmafnuz+fTAO+HBhUhT0NN3q80MXf4
	 XRFrLGXrZMMiGFYbcN5Y6izoUARkpAsftxq9gFqzjPWcSplqWk5Q8ar9UIM1N9pcSJWb7
	 zOv3NwooGg6ViV0zyMfowO8jwhTleWjFm2oXSMmVg+FnEGdK60MsQFQfsNLtpnBQFcMci
	 b1ctrQmgqKIwxzjxIF0i5QeieWTZTlp7IqMMMUqVFzIcoPkEoG867BfWodS7YeRRu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hfbQfAwP;
	arc=none smtp.remote-ip=91.218.175.206
Received: from mta0.migadu.com (out-206.mta0.migadu.com [91.218.175.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B8B606A32D
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 11:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hfbQfAwP
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=wol1yh3N3C1l/hmks7+Dzw4FkNz05K7OkEk2//24TZs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796900807; v=1; x=1797505607;
 b=hfbQfAwPQh7UMM/IGCsWr14CPnpF++uCWIDD21+KLi9jbyDh676+z9I54Ix/D/vCRQE9rCAH
 OEk+xHOkmJJPDf0QQFWxKeuJ5T6UfqUqvZbZatoFBacxUoNCSkPOfOcX3aha1iObdEEgrS2rlnD
 HZ7mgSLZIjBGtMizvxBy13DQ=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id fca0a6e80adb9382;
	Thu, 10 Dec 2026 11:06:47 +0000
X-Mizu-Trace-ID: fca0a6e80adb9382
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso9555e87.0
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 03:06:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHYSIK0zvkCgdwdgqHnVpKMNJuQGgI8XnkI9t1bG8mTlmSMLVqck1u14cSZHD4mGRBk/HV5ou4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsoDIeKNwDfSvdVFrIbmynXaj1+FB0MQuJapDeR0f3rArjZTxj
	CZp7wALzg9CBJzuX9KLfjb6K1jCnYMDx6w0LtNLOFYpxycECFEBHq9e7fD+kx4nkkQ0afNm3uIL
	ImK3z6up6rhUqCTQ7wU+drzA3dEfPsmJAbvOFiVNK
X-Received: by 2002:a05:6512:4013:b0:5bf:b994:6598 with SMTP id
 2adb3069b0e04-5c472a5997dmr84798e87.6.1796900806388; Thu, 10 Dec 2026
 03:06:46 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209082612.248647-1-fuad.tabba@linux.dev> <axpsPsUK67f2h7HA@google.com>
In-Reply-To: <axpsPsUK67f2h7HA@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 11:06:10 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
X-Gm-Features: Aa3M54orRxZZcwpWAKYggTbVFHtW6yg7-PIKxWMwU1X-3VeoHpMc6L5uuqhMbeE
Message-ID: <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Quentin Perret <qperret@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Vincent,

On Thu, 10 Dec 2026 09:09:18 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> It feels like we might as well take the write lock directly? The hypervisor
> abort path is serialized anyway.

Will do in v2.

> Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> solution either?

Returning to the guest fixes the race between vCPUs. However, GUP
returns the same -ENOMEM when something other than a vCPU holds the
reference and doesn't drop it, e.g. a page vmspliced into a pipe that
isn't read. KVM_RUN fails there, with or without this patch. If KVM
returned to the guest instead, the vCPU would keep taking the fault.

Cheers,
/fuad
