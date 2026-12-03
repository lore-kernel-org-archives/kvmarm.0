Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339156;
	b=AJDuD33McNCTGZ/AmOJ+KCVHa+jC5xdYWpNAD1ZM2lEkYgSisD6S3tkyfmrFSDR0TE5C
	 BIvOqnP1LpM/7uIJ30HbzPaO61wifWVXKl3KZXTUQODXXn2v7k+p+woyB/4ZrXzn/C19x
	 0YdfZqKYB3sC+e2kbjJIcnHKWHpHA4H7w3zsR9u6qN2Gek2Y0rCJ7D7JxokwHIO8AWue6
	 kOjlulXyGS2C2YFQXUf5Q/4oQ3qsNFtc1qAEKQFddzKMkG4mKAQ0IODDiDbpTdW79JbFA
	 FNJ4jfQlK58jR7fL4BHx0qtc3tmK+81XjAwNKF69vgLjrZjA7HWCdKA5uoZ9gwkPvAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VZGQ/GyB5CwOuAhQ/Zg9aT4Rhc62Zm5H1K5Gs/MHbbE=;
	b=Lch7CUoKRBvrr1Khf0lNpDYj+YZYwUn9hnyeVZfLMdQmz5NJQXXbw0QxugTbndHO/314
	 quxm1Mu5+Zk+spR2fvqFjpnk3Sy5q9bTZk8r5O+O9vUiQXQ0gaq2S0E8J9d72appF8hqJ
	 nrgkbiejWySkN7OTs3Yae97shzN7lm+kkYygpDv0sEI3kkNniOAXYIiDMJKhAAIbQPYBp
	 fHE0OuSuVtZwsHjv9WTGhhzTHrpJcE3UM3iPOjlFJsgJyv8cbRw+NvP/16adcZQynhjsm
	 SFcXOvONwZLQDRVgUzIXpjpsoJmp0l71XCWjCMnUeYPxREu8Y8iOl1M2125Ef5cKTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqBBma0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3CF606A322;
	Thu,  3 Dec 2026 23:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqBBma0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8C9F1F000C2;
	Thu,  3 Dec 2026 23:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796339156;
	bh=VZGQ/GyB5CwOuAhQ/Zg9aT4Rhc62Zm5H1K5Gs/MHbbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XqBBma0CRZbSxpc5VAZiIyIoJe9kT4RiXSGMMJOO2sY8ng2uheelaEIngv/yvayJ2
	 PRYlRQ2GHpJm+jWsWtBf2VqsNgZy3doi+IAD4Y8dy4TIFB2cg8qe9w21zPOkN5kdnU
	 miLIQD5cXBI0TklQzB1HAvKX4iz4cKadjhEapcmxpa8Ou+it85RvTSWiw61cKRoB8w
	 As8cwWEeKoV8D8JxGWtI08hcGDF0i9GflGutipomhXtCjX0XBzReEr4LcSrrShBSMb
	 RF4puQdDS9Yn06zj+kCTfdi4mOj5/jN665gLVE9+QIKzK8j6ofkIBE3oXD855HwTBn
	 WgL+7MtRBAc9A==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Friedrich Welter <fritz@linux.ibm.com>,
	Gautam Gala <ggala@linux.ibm.com>,
	Hariharan Mari <hari55@linux.ibm.com>,
	Hendrik Brueckner <brueckner@linux.ibm.com>,
	Nico Boehr <nrb@linux.ibm.com>,
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Steffen Eiden <seiden@linux.ibm.com>
Cc: Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Jens Remus <jremus@linux.ibm.com>
Subject: Re: (subset) [PATCH v4 00/25] KVM: s390: arm64: System Registers
Date: Thu,  3 Dec 2026 15:05:53 -0800
Message-ID: <179633874508.2758552.6348810893886804231.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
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

On Fri, 27 Nov 2026 15:22:03 +0100, Steffen Eiden wrote:
> Add system register handling for KVM/arm64 on s390. Share KVM/arm64
> code, introduce ARM guest management functions for s390 hosts, and
> implement host system register & exception handling.
> 
> This is the second series on the way to arm64 guests on s390. The first
> series laid the KVM foundation (basic module, vCPU run, simple page
> faults) and is included in v7.4. This series builds the system register
> layer on top and closes the biggest of the remaining gaps towards a
> functional guest support.
> 
> [...]

Next time around, can you please base your patches an rc tag? That's
usually how we handle patches in the kvmarm tree.

Christian, I've pushed a topic branch out for everything going
through kvmarm for you to take into s390. Let me know if you need
anything else from my end.

git://git.kernel.org/pub/scm/linux/kernel/git/oupton/linux.git kvm-arm64/sysregs-s390

Applied to next, thanks!

[01/25] KVM: arm64: Route VM ID register accesses through helpers
        https://git.kernel.org/kvmarm/kvmarm/c/41787ce90104
[02/25] KVM: arm64: Refactor idreg caching into dedicated structure
        https://git.kernel.org/kvmarm/kvmarm/c/47c2f45631cc
[03/25] KVM: arm64: Extract number of sys_reg_desc into a constant
        https://git.kernel.org/kvmarm/kvmarm/c/b82cf2ec0c50
[04/25] arm64: sysreg: Convert OSLSR to automatic register generation
        https://git.kernel.org/kvmarm/kvmarm/c/4441f11a5ae9
[05/25] arm64: vdso: Define ARM64_S390_COMMON=1 for all vdso builds
        https://git.kernel.org/kvmarm/kvmarm/c/49a53572b2c5
[06/25] arm64: Prepare headers for sysreg sharing with s390
        https://git.kernel.org/kvmarm/kvmarm/c/40e9057890e3
[07/25] arm64: Share system register related headers and functions with s390
        https://git.kernel.org/kvmarm/kvmarm/c/c84b5a5230eb
[08/25] KVM: s390: arm64: Prepare for sharing arm64 SVE and ftr-reg code
        https://git.kernel.org/kvmarm/kvmarm/c/f93928782085
[09/25] KVM: arm64: Prepare sys_regs.c for sharing with s390
        https://git.kernel.org/kvmarm/kvmarm/c/a6593a50c287
[10/25] KVM: arm64: Share system register code with s390
        https://git.kernel.org/kvmarm/kvmarm/c/150b1095045a

--
Best,
Oliver
