Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398581;
	b=tknIWzl1uPGAWwBOKhsRkg+qAN1sgIOO6JBMlzzwrSJQ57mKt1Jq/cQsau2n/BRSvtGA
	 x4YMTSQpLTcBF1alp2Eqn1JDnUcFMqN8UWG+nKLwLRDVUObDdWb69v675JS1cXcAPG3ty
	 56ZcXXj5jKYbr1kGJCftf1wEaQDGw2OiusDoLHJB0fbCpsWO/oWIFNBDo1bjou3tSUuGc
	 oCdzHmu3OFdVzA1D7W4HAzXX77+XZDL5fQAaqzGd2eX5nen1IYTF5Tx5sQjVsn10Uau2K
	 C5hpeUQA6DsQWvNe43jeflodbQCJXjbfdVwM8nqdv7A++sjDJh6DffQGpMbDHdtKmlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398581;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=RMLtevl0IyaAX3xUnQa/JhjliYQNJmmGmtGGWiHt8LQ=;
	b=nE5q5++IlKVraaoWZFWLuuCYOM/N+mWppPzACGVZiC5eIDMGFyqitbCG2Kq/BnxBwdWa
	 UFp+lzWWwiPlWuJX0glJ20dEXnV87tKwMUHWAgBm6wDJE5u8E6M2LqEAaLz9DtygfvrsV
	 OPHzpIt1mGJ/I/eqitbCXMXXh392OU2B735kwIpnucyDnKkBNf2ApnRSCiqDt7HPA7IPp
	 +37Q+WZSl+fJe8RUB/db8/x1p4oCdp259i/gqGv96xiQZVPWTqbblHxjWvBKkYUo4hGDF
	 ksjWLWOwMdBQ46d6k7nbN7EAcxhkOAb4BAEjLUyhKKsiLLd4kCoFPFbzpfv3rWdho5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HtxdN/v/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212A6606A335;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtxdN/v/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6091F000CE;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398580;
	bh=RMLtevl0IyaAX3xUnQa/JhjliYQNJmmGmtGGWiHt8LQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HtxdN/v/bZhZH+l1AIOnkQ5g2GgOsffC9NJxQ62RBn3PtImqaFuNn3pG6NevsswiN
	 crWZ2thoBomTLk7jY6kKFNmYtcX7rW6zOEnxfm2zzxJtNrPAlq7Jk9279YC0jYPYzD
	 FZW54asetwbSPUYc3LN2dR9fG8wU7TCSkV/bItAsx2olB0BYgQbNud4CI+sfTx8T07
	 wwfQB0Ma06pY+6ePIKsAEDSfsci3e9EsT3AsdXav2sWkSeSMku73jE9ua0RvO29jc3
	 P1hdhbwH35Vl5UFXU+pAys2N2k7aBYwqq2U+AnK0kCBL45LJdF+G3epiRi9y7y+9Hu
	 hauAnq4Ngbt9g==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKc-00000007BHq-2Cqc;
	Fri, 04 Dec 2026 15:36:18 +0000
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
	Mark Brown <broonie@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Handle trapped reads of SCTLR2_EL2
Date: Fri,  4 Dec 2026 15:36:10 +0000
Message-ID: <179639847313.1420428.13195913163275974743.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
References: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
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
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, broonie@kernel.org, ljs@kernel.org, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Sat, 28 Nov 2026 21:33:52 +0000, Mark Brown wrote:
> A read of SCTLR2_EL2 from virtual EL2 can trap to the hypervisor for
> local emulation.  The descriptor for it uses access_vm_reg(), which
> is intended to handle writes trapped by HCR_EL2.TVM and calls BUG_ON()
> for a read.
> 
> Use access_rw() for SCTLR2_EL2, as is done for SCTLR_EL2, which provides
> a straightforward read path.  For the write path this drops the use of
> kvm_toggle_cache() which checks if cache flushes or disabling of
> HCR_EL2.TVM are required.  The cache state is not managed in SCTLR2_EL2
> so a write to it cannot trigger a flush.  If the caches were already on
> we would delay disabling HCR_EL2.TVM.  Since SCTLR2_EL2 should only be
> present on systems with FEAT_S2FWB this should not occur, but in any
> case it would be a performance rather than correctness issue.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Handle trapped reads of SCTLR2_EL2
      commit: bafb0d70cc7982aff58fb78c08a5c69bf767c812

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


