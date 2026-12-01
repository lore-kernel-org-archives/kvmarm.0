Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157910;
	b=HMG0ob/XzXB1O2XwmsRZGG1gB2WcNtD6/eDzfZKRReuIOvrE/LTShC5eveobRsY4iWee
	 Jm9hsC/ma7N1K66Bn6kyoimc9X6iMZqmzJvNCpwZmNygG2Nrdna6n9BpiTbvSjBcw/OkR
	 e2NY3qYuxNcr+qt1Cnemxyrq/eyazDXz3TlXHGRKLlcjd0sCFrJ6Euc72lgkBLOn2j0H3
	 MIRdv21t8WYo0r3BJt8UFsrD2capODOCySAzpYOoTt9f0iVBR5Nd+GMZgKG3P5Puosnay
	 dsP2hYDHGh53Bmms7CaMtNtYx53jVyDdzWzAv2117vErkBquD6yntqiNA7/2c4M6ZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YfWOWX0NBlZYv0GkI2WVTxHccskh6v9enc8LmHtTotQ=;
	b=E0BuxDxArrnNGc+wmIWYfO0owoA1tdbaDVlrXsBhYNKWundYPl3eBXh4BRgjcBui3iOM
	 1+XRBR+zL/G5X9F8GPL8P5FAZJWiokVCSglJI4tOThwnMqoDlXygLW1TE3+NZpRKmR8tq
	 nUc/+aDu2euFe960Uit0oKcnRPej4huILplpI41dk3l3oiP6QpIvq6XRvHq3p9u36a2vH
	 vhGRxZknUH5bCf7GtbSevlyK0wMoglPnbTIPHjgan3ny7R6Rc14V1VDUnVuVkeeEommYA
	 HvKbv4hKZdv5o39EYzJZ93G2ByH6BGB5OtKLxfrmJOrNTpsoOsoSSGLhK+70dQCQ/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wn69Pmg4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A77E606A330;
	Tue,  1 Dec 2026 20:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wn69Pmg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0621F00893;
	Tue,  1 Dec 2026 20:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157909;
	bh=YfWOWX0NBlZYv0GkI2WVTxHccskh6v9enc8LmHtTotQ=;
	h=From:To:Cc:Subject:Date;
	b=Wn69Pmg4RRW/141NN95Xairsvs7ah1Sbg3YoXnnufMbI4jZ20NQE9YNqxNAl6QIfE
	 SiNerYq1eiV7UvBx5nCf/UCvL+87+iQRZQu/h3/XUFO1xxapRZMH8coDx+FK6H0645
	 XktSSrEYSCFCegdJOpiwxzLqrDVtU3D76xif1Xn0b2cQJNl1mLZMekBMnWY7fTDhj/
	 rZ7I+z6cXL4/ybBIo1kqPXykisA2njiBBuU8vOgcSoTY930rkKXZgyOmiLYDyvtFFQ
	 a+xGktheo4XUfv1OvKSlkdIT2MDWI/Y8RgzixfD+kcaGIXwFelK8n9Zhavc1XC0zO6
	 Xj4IuIs099lcQ==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Neal Gompa <neal@gompa.dev>,
	Radu Rendec <radu@rendec.net>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-perf-users@vger.kernel.org
Subject: [PATCH 0/4] KVM: arm64: Fixes for guest-only PMU event overflows on Apple Silicon
Date: Tue,  1 Dec 2026 12:44:58 -0800
Message-ID: <20261201204502.1813335-1-oupton@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A rather annoying detail of the Apple CPU PMU is that the FIQ appears to
depend on the event filter configuration / value of HCR_EL2.TGE. Events
that filter out the host ELs do not appear to drive the FIQ line when
HCR_EL2.TGE=1.

This manifests when using the vPMU for sampling inside of a KVM guest,
as the overflowed PMU generates a storm of FIQs that are no longer
pending by the time interrupts are unmasked.

This series performs a rather disgusting hack to work around the issue,
forcing a pending FIQ by performing a self-IPI when exiting due to a FIQ
and the PMU is in an interrupt condition. The mitigation works on all
implementations that support PMUv3 traps as the 'fast' IPI feature (IPIs
taken as a FIQ) long predates vPMU support.

Applies to 7.4-rc3, tested with various perf record invocations in an L1
KVM guest.

Oliver Upton (4):
  KVM: arm64: Track IRQ and FIQ exceptions separately
  perf kvm stat: Add new 'ARM_EXCEPTION_FIQ' exception type
  KVM: arm64: Let the irqchip provide a fixup for FIQs taken to EL2
  irqchip/apple-aic: Work around FIQ storms upon vPMU counter overflow

 arch/arm64/include/asm/kvm_asm.h              | 12 ++++---
 arch/arm64/kvm/arm.c                          |  5 ++-
 arch/arm64/kvm/handle_exit.c                  |  1 +
 arch/arm64/kvm/hyp/entry.S                    |  6 ++++
 arch/arm64/kvm/hyp/hyp-entry.S                |  6 +++-
 arch/arm64/kvm/hyp/include/hyp/switch.h       |  4 +--
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  2 ++
 arch/arm64/kvm/vgic/vgic-init.c               |  6 ++++
 arch/arm64/kvm/vgic/vgic.h                    |  9 +++++
 drivers/irqchip/irq-apple-aic.c               | 33 +++++++++++++++++--
 include/kvm/arm_vgic.h                        |  4 +++
 include/linux/irqchip/arm-vgic-info.h         |  3 ++
 .../kvm-stat-arch/arm64_exception_types.h     |  2 ++
 13 files changed, 83 insertions(+), 10 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

