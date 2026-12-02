Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223432;
	b=bw/RWyWgEhO6WQJ8JZ9hpJPkXmyrOiUcIJmJe5WjLdAsLOOV1zXQm3p1v8d6vWfUt286
	 S8PsBvssgR14EQqOMWrlBgYSCUkNoFdwczbC3htX03+GbfqRjxEGTqSqLyTyjnjavGN/T
	 iRNRR6a8z7oJhcksYutDao6ezFEyjrumUQvDfmjBlp9JtO8YhiPEo9dFGzIGEiZ0V+IQ7
	 qEYZBbKGgv9wtfTCNAZL2xfkurLQZ3DORd4iPVnBp2ok22oiiIVaEm0B8EkXsRBj95cUa
	 5EBDUG3lTZ579YCZoru3m4WPlLBiZmZiszIaRXHfgQA6lu6v01BgvgrF1+BezXB3SaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223432;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=UG1df1p/40ef7h5pyAWcmT8fc2oeFwspTj6Cq1idPKI=;
	b=GdgWVwLMEcBBmEJH8evhFZtgvDSbqRSSbgKifREV9433Sc/EUFFnKiwtVXEfmlB4q7uX
	 hI+KHgdIsDN00SkeWzGcHrgj6mHFMT2iOOiwIUmFde6vZAoKVwH8cOeieHm8WRHhnymcX
	 IcopP4sZYLcnP+Vf4uhDWoqA5ZJ/uX+3ZVOXh/Jn6Yep2b2NB5ObkI2d7ME6I3zqm90tD
	 GC+OfZ62/5KggEOW2101pwGyJLPF1K5uajxqmrA3/xVF/dWv0HKL9ryXSXT3QvNdVwyhj
	 +3mSWDG7iOKoxhbpn9D4SFpuxGL0dRDP4lmCTHtFTp+OGdZ+slDQkC3lmtRaqJCxu4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wEUDHivp;
	arc=none smtp.remote-ip=95.215.58.164
Received: from mta1.migadu.com (out-164.mta1.migadu.com [95.215.58.164])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62496606A32E
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 14:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62496606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wEUDHivp
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=XDacL/ldpbXTKr1UItDPSgKz92oSwp4ZvwbANJ51pOM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796223429; v=1; x=1796828229;
 b=wEUDHivpqxXYeI/0Qgu7keZ7aSCn67w5egK1GHI0ik0UJzDCbqeZIWKNCQWMj4WfhtlHUp0q
 afuLHvES1PmaZRehXIBVbXH+tpZZ4g3ODHe5AWxdi8wkpDT1HXg+JS25Hi1OvYBebIHgRiG+Vmb
 rAyUGebuMXebaMGhQ40MX9wI=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d02447514f5054fd;
	Wed, 02 Dec 2026 14:57:09 +0000
X-Mizu-Trace-ID: d02447514f5054fd
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c35549daeaso6614e87.0
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 06:57:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFsvK/natGIeUUeNFtyhS/aOtgvEfchLkaBTzYzV/W5FCutW58ZFq47+O5X6lBVGM/ZpNUiJs8=@lists.linux.dev
X-Gm-Message-State: APuU4Z+qSv8yBGL4fNwE27tKV1jLTVKvQdJb7kIwiabMsyHvNJ/0aZde
	OMV8XbagUVDM0XTRHida1SmE8NQtdlqQz0ln/Asx0wnVVgksn2EsjzDsT8ZqfPHh/32qwfzh63e
	FijMMdYfTT96iCpWt6N6gK9fewIAO0YjkDFhosahj
X-Received: by 2002:a05:6512:b94:b0:5c1:a93b:13c2 with SMTP id
 2adb3069b0e04-5c36e1c3c52mr155550e87.6.1796223424030; Wed, 02 Dec 2026
 06:57:04 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
 <20261130144438.3176276-4-fuad.tabba@linux.dev> <86bj73ye5h.wl-maz@kernel.org>
In-Reply-To: <86bj73ye5h.wl-maz@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 14:56:27 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyV8473MprAkwG6F3sBXZU7ooMvsS-M4=CbBHu5Q43e6w@mail.gmail.com>
X-Gm-Features: Aa3M54pWzEBHxgWNBpNskGdNDbuW5ZYugeiTzHjr9fXRk7q9QmsWjXAxSXnXsqE
Message-ID: <CA+EHjTyV8473MprAkwG6F3sBXZU7ooMvsS-M4=CbBHu5Q43e6w@mail.gmail.com>
Subject: Re: [PATCH 3/3] KVM: arm64: Don't run a protected vCPU that was
 caught in AArch32
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Vincent Donnefort <vdonnefort@google.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Marc,

On Wed, 02 Dec 2026 14:02:02 +0000, Marc Zyngier <maz@kernel.org> wrote:
[...]
> This is yet another weird difference in behaviour that is visible from
> userspace. Also, once a vcpu is "unrunnable", the whole guest is
> pretty much dead (I can't see how it is going to recover from a vcpu
> being gone).
>
> I wonder if we should promote the "red-handed" behaviour to being a
> case of kvm_vm_dead(). This would solve all our problems once and for
> all.

I'll do that in v2, for both protected and non-protected vCPUs.

I'll also drop the first two patches, since KVM would no longer clear
VCPU_INITIALIZED on a vCPU that has run, unless you'd like to keep the
first one for stable.

> The other solution is of course to wipe AArch32 support altogether.
>
>         M. (tempted...)

First nVHE, now AArch32. You're on a roll... off with their heads!

Cheers,
/fuad
