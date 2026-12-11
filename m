Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984650;
	b=NTnQw0Hw0Y7O1p3/TEgC7GPIDk9F1oqDJux9FoSPic33mMzrsuH2/iyrRgVwLKBgLYPD
	 /09Y1kQfi2xnECt3xCcxmIv2m/V1Ojpxtxpo9HACEM2bX+mZzPlh8h7O1zRkCGvzqeLhn
	 OkNEC6l31NUAJQ8JzH2tL5+AQCkXEtpwHkS/oKoz5WU0i19g8WeqhADs+blp3gt0psNaT
	 1+4CqQVdiGXQebI9lL2iO+VzcUlYOn9cD/ZS0EbfBqU3eIU5sjTDpyQh958Ff4vSDa/uu
	 aXcJErgi/+DqaHrDQLnOg54+5jHApKelk1uDJ1yVnD2Ea2TXYa1UQQ1FfpqxQUMfdAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984650;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=qw2r2996Iag51+7L0AUduEw3jyQYgJ5CdBRQstLReWU=;
	b=ibQQ22YdFvo9RavSXst+9LevQCP9h1hdLIpFL4Z9IhtjeseBIphV78RBgoUvmsYBoMY1
	 6X/6Udr/5mv7WZ8ewMn0xdvopuGVnBCNaZinb2qNRGfpDjvA6IEUJGlXi/rU4RXNnvpZm
	 LXxSfdFNCT0Uysahy2nkdsG+luW7c3R3fMLeTAXIx8ro5ifx4zzIbPS2d/NYCVIiv05gz
	 cMhMdmo8Ml8pKIQ05doiPBDeDPwUVN6WTSWMrpRL+wNevOhAZl0FBMHXW1wC1LIqJXPpN
	 6feWtjqiIgqKMdzp7qm+JhRE8xw6V2IheiJyNo4u+sCjeT5yLS4TArOwsubFX/vtDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EO5M4qOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F039606A32E;
	Fri, 11 Dec 2026 10:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EO5M4qOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB161F0092B;
	Fri, 11 Dec 2026 10:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984650;
	bh=qw2r2996Iag51+7L0AUduEw3jyQYgJ5CdBRQstLReWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EO5M4qOmTF4oYp8UXB9lMgxO0PH3jlx3h5V+23K8/rGDzEqKTOTrbxOiozedgT/mN
	 gSjhN/QEBveAHKMZoua2JjUCzr5F4vkASwSXZvbc7K0VHHlY09vIuQthn3SbSzJ0Db
	 dtCpR60JbTQtYoMd8VQMmLzQuILIB3MMqx4M1oDQKC7PhqpViPG4sbiUgjddMHIsLs
	 V63YVb2eJ/JPDcTjZc+rgZ9+jnfETvBHvJjDF6axnLVC/uzKZ3BIIbIoPUytGOe9NT
	 XqoAGnHWQc1+on49ya5vo1UNfO4bJxXM3RlIEqSqgGmBcn1l7xgR08sAZHKTT6OdFE
	 kW1v5+tJZkrqQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xbxnM-0000000A3gj-0dbT;
	Fri, 11 Dec 2026 10:24:08 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Jia He <justin.he@arm.com>
Cc: nd@arm.com,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4 0/3] KVM: arm64: Initialise vCPU state before vcpu_load() in pre-fault and set-events
Date: Fri, 11 Dec 2026 10:23:58 +0000
Message-ID: <179698462864.2285069.8664181641013969756.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207142851.3709151-1-justin.he@arm.com>
References: <20261207142851.3709151-1-justin.he@arm.com>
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
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, justin.he@arm.com, nd@arm.com, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, Sascha.Bischoff@arm.com, ljs@kernel.org, dan@pereq.eu, yaoyuan@linux.alibaba.com, weilin.chang@arm.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Mon, 07 Dec 2026 14:28:48 +0000, Jia He wrote:
> KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load() before
> the first KVM_RUN, while arm64 only initialises sysreg_masks, traps,
> vncr_tlb and nested vGIC state on the first KVM_RUN. On NV, this lets
> userspace trigger a NULL vncr_tlb dereference in kvm_map_l1_vncr() and
> evaluate KVM_SET_VCPU_EVENTS routing against unfinalised sysreg masks.
> 
> Following the v3 discussion with Marc and Wei-Lin, v4 replaces the
> partial-loading approach with early one-time vCPU initialisation
> (kvm_vcpu_first_run_init(), tracked by VCPU_HAS_RUN_ONCE instead of
> vcpu->pid) before vcpu_load(). The kernel fix is split into patch 1
> (KVM_SET_VCPU_EVENTS, Cc: stable for 5651590be08a) and patch 2
> (KVM_PRE_FAULT_MEMORY, new in 7.4). Patch 3 updates
> nv_pre_fault_memory_test.
> 
> [...]

Applied to fixes, thanks!

[1/3] KVM: arm64: Initialise vCPU state before vcpu_load() in KVM_SET_VCPU_EVENTS
      commit: 45b49b9ae9dc730b0903a5d7497e7fa7c1c64995
[2/3] KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
      commit: e0c6b1757f6684eb9fb10f83dc17d25768a64dbb
[3/3] KVM: selftests: arm64: Test pre-first-run KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
      commit: f60bffcd0aecfaee169d708ec072eb8626780a49

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


