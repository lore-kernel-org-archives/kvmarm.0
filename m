Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492698;
	b=McOe7Fqxckv9USL2vA6bMuOA5yHhAr9z8YnhOaIBoht/SAZZSlivbG5lx/Yl/LEstXIf
	 SZ54BJUiLvutvHch/NrUr4ASjNdhvdu0vgWoOQtKIsvqLW5z5gIZoTsbV9UvIZi+rxuZp
	 ZCSxFbceytZbDEylxNv+Srv5xxFDzedAL7dtqSbIUx1SvlMpGYuY23jF0/q+qWYS3Swo0
	 NDboxK8nUkZWgT6XOVytZ766aEZNPq1OgUP91yn2Ki6ccXbqS5z67q2XrHsITTEsiElfc
	 mVh9JWyn0K9uOUyGZKWgfnTAXwt/20s28YKpPH4IGOO4QtpA+RFV3g+8f8V7WwKkoSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492698;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=otEAy6La5f9vg6k3Heh0ftTtC/3rXzyCLjX8KriRtOk=;
	b=Ht7fTTlLIpM+O+m0Vbfrai04yvW0/YpHOWOx4/3aKm7w1qubgS9iFgifhqgqwBePHHOz
	 WN7poUgyiyJr/ADwQ+y+D25uCYTJAdkt65MT1L026Q6kKVlW55MqnYcI67sW4lW5RXPTd
	 /i76LeLzCZwE3+h3E0U6keRaFr3L6ds/i5T7dCh9TKbbXpD+Iwsfrz0noWOxN+JWruovx
	 WR3aenqIL0AmtEXR/Whs6/dV5ntFiAvSzOymkNbkJ0lOIAuE2XfsOOELdz2yYo8ynHxGr
	 8EV6UEOU9wb8Xaq08Tho0oCQ/5B3jV0F6z32/BFvTFaTf6EQW9ew34Ddadpej9pR+9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAhEqy0x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08D9606A322;
	Sat,  5 Dec 2026 17:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAhEqy0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AF361F00A10;
	Sat,  5 Dec 2026 17:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492698;
	bh=otEAy6La5f9vg6k3Heh0ftTtC/3rXzyCLjX8KriRtOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EAhEqy0xoL7+P9CTX6mNctUfc5TKpPSWEZMr8CZcIEfEfuXLjRY6VFTnB6gNQFdua
	 mRgZIUgU4Xy06k4FXwW9UQGevpiApuwlIP5jugZaxY9mZI9ruHIsVQwQmqbLeBr2e3
	 XPPykhB1VrJlWNvzRc8+XpJ1ts/vZYRz2rUe60ddg1mGzDYuBAXnUPZUYUX4Qlz1IV
	 rue4BQcA8T97JVKVlpw1MBmr79jkbbYcnGSVCIQ8jOJVLRFrW8+IWCYqeePXfxe7Sk
	 u0FuFjj5njJ1QNt57wKFDyu9xPwXey1Ig/2E2L/w3Tt7nSls+/js7RMjhPSXGhMCb/
	 nGlKay0GUWaIQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZtoe-00000007Zcx-3ASQ;
	Sat, 05 Dec 2026 17:44:56 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Gavin Shan <gshan@redhat.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] KVM: arm64: Fix stage-2 THP mapping on hosts with 2-level page tables
Date: Sat,  5 Dec 2026 17:44:52 +0000
Message-ID: <179649268701.1448903.8735133838538519114.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123103505.1006067-1-fuad.tabba@linux.dev>
References: <20261123103505.1006067-1-fuad.tabba@linux.dev>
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
X-SA-Exim-Rcpt-To: oupton@kernel.org, kvmarm@lists.linux.dev, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, gshan@redhat.com, alexandru.elisei@arm.com, vdonnefort@google.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Mon, 23 Nov 2026 10:35:03 +0000, Fuad Tabba wrote:
> A fix for how KVM maps a THP at stage-2 on a host with 2-level page
> tables (64K pages with a 42-bit VA, or 16K pages with a 36-bit VA).
> There, KVM also maps the host memory that follows a THP into the guest
> if the guest's first access to the THP isn't to its first page.
> 
> transparent_hugepage_adjust() is meant to round the faulting pfn down to
> the start of the THP, but its mask is a no-op when the PMD level is
> folded, and has been since THP support was added. Before 6f745f1bb5bf2
> ("KVM: arm64: Convert user_mem_abort() to generic page-table API"), KVM
> mapped only the THP anyway, which is why the Fixes: tag is on that
> commit. Kernels before f583a53c2b8a ("KVM: arm64: Make fault_ipa
> immutable") round the IPA with PMD_MASK, so only the pfn line of the fix
> applies there.
> 
> [...]

Applied to fixes, thanks!

[1/2] KVM: arm64: Fix THP block mapping when the PMD level is folded
      commit: fb92b5981ae3c0c2ecea37c234c73d821cfff005
[2/2] KVM: arm64: selftests: Test a THP whose first fault is on a tail page
      commit: fd7b77b7fdebab211d7b624b41e2a8e0dcfac859

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


