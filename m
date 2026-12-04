Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398581;
	b=1ZGFSH/cdLFl4XpowmjGRZP9o7IpdchMBUJRN359ajBeSiTiO289AqA5eUD6EwhBUR9T
	 h7KrCY2rpepcwNF9aVJZ6IXR+OtPBuNxEYMvPVvMznTIqaDQRb8hfZhjZQShj5+UsWWuY
	 ThvHOu28buwP3cTP/Z2IzkNR60fcAZPwQPdIqVeAtqnafeTbRVmUKnTzFfw3dKR0bRsTd
	 7hevz518d/9nfyi/uCkz+CqI9IooO9pIbKYF/zUecEKDBZrmUwsphIp+aTdUBi/FP2zcj
	 LDud00KS0/4xpy/HlDznyPey19d7RANRt9e7liDHwZiaj3W0GSPn/UcmuExko9X3LsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398581;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=+/v04keVGNElpkV3A+Gf/vT9aMtECcWY9IW6H+I5ZN8=;
	b=d3nF3JB+f0bMp3o5Kf7fkQxT70Asvjm40AaDTsVRzAYTdqm/P16WXh/UZsU5lvfowdp1
	 nYDxdsv1GeaH2Y6CskJoLRDiaKaAD6cvuESrvUJiHT9Q4MgBA52UhoR40dT4evLHjmJ9S
	 ML9r/JaMZzZHjusfvf3+C/BgI5hfrFMpI2W3UDeItETXBpP7zYdGemtQARgDm/2DngmNn
	 6ZHkXp+5cpZ/zCPKhRLauCU+Bnf/g0SvQ/3MNxr9WrprCH1y7P1ffHTSTRk37wPlCjPXX
	 AAigRA08U82QP2pW0kFabbtlN2w5oLhsgEBMrc7drXhI3engNDRrPP66L80OuqJ1Fog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XezDXnP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B652606A333;
	Fri,  4 Dec 2026 15:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XezDXnP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B781F0092C;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398581;
	bh=+/v04keVGNElpkV3A+Gf/vT9aMtECcWY9IW6H+I5ZN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XezDXnP3rNbv9a6SjOegtW22nO6U7Y61qsehtKyhMOOFjSIw/sYbdgmBIWhrd18LE
	 hUOOKl93V6hyACcQapJ569KbW+pCAyTgFZzdP+8M6KKrOmSVt4mMlw+XaiMkX5CRBp
	 JEDakAkDrrA2CWmjB5ZhjanBhyaZsYx7pEX5p3R0tkvatb6gt+ZYrICxHObmDNwanu
	 szzYoBzQNjPE2nYDuGHW3Hpm6hKr0boAspxdJ+rxDlrOMT4aXVEVEt+bsYSOCgZLBa
	 mUYMSDWhjZwftp9jj98zlnO6KAnyzOkwsfM5b5bmREQy9DHeSTVA8+jSYcZnhk+w0n
	 uC2RuYzS+Y38A==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKd-00000007BHq-0ODT;
	Fri, 04 Dec 2026 15:36:19 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] KVM: arm64: vgic-v3: Fix redistributor region indices above 255
Date: Fri,  4 Dec 2026 15:36:12 +0000
Message-ID: <179639847310.1420428.14982921754133566910.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com>
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com>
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
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, eric.auger@redhat.com, christoffer.dall@arm.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, raffaele.tranfaglia@gmail.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Tue, 01 Dec 2026 08:30:09 +0000, Raffaele Tranfaglia wrote:
> The index field of KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION is 12 bits wide,
> but kvm_vgic_addr() keeps it in a u8, so indices from 256 upwards alias
> indices 0 to 255. Reading region 256 returns region 0, the first region
> can be registered with index 256, and region 256 can never be
> registered.
> 
> Patch 1 keeps the index in a u32, the type the redistributor region
> helpers already take.
> Patch 2 extends the vgic_init selftest to cover index 256, which fails
> without patch 1.
> 
> [...]

Applied to fixes, thanks!

[1/2] KVM: arm64: vgic-v3: Don't truncate the redistributor region index
      commit: 7aefef11bab0197242ad95f981df1a2250c74b10
[2/2] KVM: arm64: selftests: Test redistributor region indices above 255
      commit: 62e5609d453f15d4caec25d46204b957d7dc5b3a

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


