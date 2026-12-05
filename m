Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492608;
	b=hemQZDaC0E8pjlBUdv+jwQMWH5js5fzATt9tBtDAhAMLumMpRDMAAFg3DIc/dRapJkk5
	 8FGrrVDdwKXNvfxI7Mpan4W8mX1ejR5qRIFtTVhc9yMw56B7AaME4rkjxdAG33RhTxzQB
	 34RpsEnXaWk04cOWK1rdpuBGroFbMfwhgNrjiUkmM7JSY4LVML7Wez/FRSPpV9GXRdsFa
	 pxouee/66LruSjm66ZaHfaO+xbjlCdrOuFj699oTVaABjujzgWBaJlJBqwCY77sBYs7eF
	 HMbKwcmEYWoHQ9oOIk9WIrJVO1thJoI4UMxxucrE+MM3AbQ/KkTKPCHsIaaggJB25fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492608;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=cFqye2kNQwPyeNt0AUg4svHzlfynrqadFbG6wdaQCRI=;
	b=42U4EIe5GiLg4xOjJjXc4sQD5H3634KYCLT4FdsaGWe5K5iXjTABozMhtyrRG74AJU/8
	 hduWIze3b7pcyof6aqrv4Kk8o9yoczTIeRVB5axFE0jxG8uUvXrXEp9Oo7nUs9BT+5JmB
	 aqtpwTYFVJ6VqqhzTgeZkHa6leXzUFd52iO9SU03FQo91tuhotwhu48RQVsaEP1X4u9RI
	 Zrsrn2GjOxROeO3uBigwThrXu7MrqnNp47GctT8XGRRwxJRJsi3Z7bK/xxoE3vepEdLCK
	 ODQBIQY09KhFLQEWcleajYFvq8loe9bJOcMjelk6w62vHA6x2NJol55u0/haWPHC54w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NI+9YBqS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEE0606A31F;
	Sat,  5 Dec 2026 17:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NI+9YBqS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A272A1F00936;
	Sat,  5 Dec 2026 17:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492608;
	bh=cFqye2kNQwPyeNt0AUg4svHzlfynrqadFbG6wdaQCRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NI+9YBqSs71SBBEKFOsMUqv+scZtpa4Df1flpAR1RhpvRJxXgfnY29u0AQFfH0VRv
	 m0TBIUknUgw80xq5BvkyzmPZVrN5O/Pa/ts9Zfbcr8g082YvSZauvaS1uWmTncPRJA
	 qSj4OehlGYpfk7zyl12tThdXuy8bjUDb/Fte91ZdTTmmrg/npmGUazNJIsVwS5pCKv
	 uAZlBJVWLk7g11eQOCLiTpj+slPeoqpEYug8AJn9zm1Zhwl3IArD2oGZ38H130qpzS
	 7HlOISoc9TSbSCcElaOxiNOaKW58Kl5i2hKtufF7gCtfXm1G+Rv8IPjXWIUCyz64CH
	 5t4b0Gg+p5NBg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZtnC-00000007Zbh-0Mt1;
	Sat, 05 Dec 2026 17:43:26 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Jia He <justin.he@arm.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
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
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/3] KVM: arm64: nv: VNCR page mapping fixes
Date: Sat,  5 Dec 2026 17:43:23 +0000
Message-ID: <179649257064.1448758.15848623648088168282.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205103844.3405166-1-justin.he@arm.com>
References: <20261205103844.3405166-1-justin.he@arm.com>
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
X-SA-Exim-Rcpt-To: oupton@kernel.org, justin.he@arm.com, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Sat, 05 Dec 2026 10:38:41 +0000, Jia He wrote:
> Fix the VNCR fixmap offset on hosts with 16K or 64K pages and inject
> the fault recorded by the stage-1 walker when an AF update fails.
> Add a selftest for both fixes.
> 
> Changes since v4:
> - Drop patch 4 (cacheable PFNMAP VNCR support) per Marc's feedback.
> - Patch 3: check EL2/vGICv3 support via test_supports_el2(), save errno
>   before calling vcpu_get_stat(), track SIGALRM with a flag and
>   setitimer(), and report results with kselftest TAP helpers (Sashiko).
>   Verified on Neoverse-N2 with 4K host pages (3/3 TAP pass, clean SKIP
>   under NV=0).
> 
> [...]

Applied to fixes, thanks!

[1/3] KVM: arm64: nv: Locate the VNCR page in the host page from its PA
      commit: b812841b80b2c489ff0ca4b1e489691d2e19d59b
[2/3] KVM: arm64: nv: Inject an SEA when the VNCR walk cannot set the AF
      commit: 553057b66907826e4d78334a2f85c8eb22d22dca
[3/3] KVM: arm64: selftests: Add a test for VNCR_EL2 translation faults
      commit: 7d9aa65ce555c0fe0492dc0df50cedca5e6ac44e

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


