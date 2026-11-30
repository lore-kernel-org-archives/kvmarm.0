Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028507;
	b=3pBFHasHNck5PMyMf9tjoPqYEpCTsLgRJDIJlbJacMZbtcqmb2+3zkZa2WJYXP1rb9Hu
	 Ft7Ieykcfa6dz6yD5mpYud86d8n4Qa3FNr0QJU8ZDzQj59N0yXVfBrPoGr0WahZw2EukW
	 5MxOAZ6Oa5GAcOAcRMBSoaHDm9TDFkQHvCCNKki6wPb0/RBBQwJ2mmFJhJobiXiw9YOek
	 sJdQ59S6Z8xp518n/SJlNjBt9wDmwmOwYReX6mYgu9UBIzuP80jJ6pMUDNcYPecWIX+4p
	 fSdAZbVLPXDvJypied5J8pd6zJ3sKVIDOUQ2kjD+146wBoCA/+kgSLEfyK5dAZ5yv6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
	b=egW8kaA4NrJtQ7eUTA3gXvsbtxCpdbsFbYSAYKE/6n1udhHh7hKcUh6ah7UhjFF5Kptp
	 4EKVetcFSU+SV+Tj8LvobpdrSg1TLqehmihK6xQpQhhoFuydhctxyNK1j+AGxzDVBshwz
	 3XqgeouM5vU/v610oS8FjCzRFY/5SzLyXHEv+FINGcw6eu76jqxF4NrYiqCFl97H9I2ol
	 Lwl12ubUEY6OXC2Qd+F8VvAc8NXNZw9YboLeatXOM0YqYl15SgtR7Wj/glXl2Vn+tYY0I
	 0wpTFtdpaZ7EuKjRsP9S/iU1TV9IiaAsjKk8wXUeKJwNwxUk+oHAXHSVyPwkUW+GTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=gTuYMXHs;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04A9606A685
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F04A9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=gTuYMXHs
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so5788762f8f.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028504; x=1796633304; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
        b=gTuYMXHsA1pCaC0RyNYE8tdpAk4r/frlF6qzZkCdJg1JNOPuqO4Nd9BaUhh1pYVAOa
         +Nhy32i3oDM1Uo2RjV/zrl/9/D+q7UN5FtP7VXMtnxuZYeDSEP+IK++Y6vnIXrChHJnk
         VrqA9ryr7ehTUmZufiiBAoHYlpeW8Q+xuQqpTnzyqSRpmbePM9OE0SQ8L9UNNzTk8852
         Gvyze1qvZ4CWH2zXGY4A23GtvmF4q7RV9wedMFKaj9qhr+kulb2XclysIJympmaLWbrY
         qyOTOdLbAo70r9GyMSiiNk/V1s15k0NK0IdvCk8iWrg/JAQ6f0q27RDadVMT+IT+bn3v
         ATPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028504; x=1796633304;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
        b=JOY1bJv9gQgG95BfWUG3HHcBpIs1YyeBsHSlHmbB/yPNqTYwsgfXWJNH17sx3qcAFx
         GGT3peIOuaCjloPABVrlx3PUEdJAW3qM/odY/0A0fmZ2IoHuWLbm1S01I7bgmsqA5Pr5
         uMlmm3q0Y7Z/L4TDmLmxZUDfRq/Owd2aEPuLpgt9nHpyz4Gap5GKRsQOUabPYZTEJIFt
         thy+HLyTaHS0kVEbakbByekKxD8+alZO4S/Kjqfg5gc/wRo6yrCBelJPEr7k2x/dGH6P
         +EmACztvvnyKghu1TyJY5usyBfOqYtcDki/8cfO1AVx3BzXx/vK1cuROI7EOGq8k4AlS
         M5jg==
X-Forwarded-Encrypted: i=1; AL+hErHKvbTeoyiCtY2izA77FCs7FsEttzueoQ6fABqR2xJHIyjST2UmC2abiAr3foo7aoPgtGYv1xU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+41W0QF5Oexhc+m0Fi8/bVdBDvHTcgdU0soVnpI2LWf4RP2Q4E
	zqQmluvWjuh2nbXOeQEwRUiDeywmerKOpmfxEuUbLKDZt2GNvycjnq2mopKJo+2JSX8=
X-Gm-Gg: AZFdTZcAQ+XrNRUAazkkR1n2DYqpQLrIn1iauVRn8MAAvbLqkz/tFs3xVnkWqwi5N0y
	SciUIkjCYVB7udRsU9zBk186Nh9I7JE8ZZhQvCtFrRcA4t1N8rrxmtExsYaVzOzSGNIj6F0EOmG
	XRkjsVhWQ7cqyUi9i04IW37KtwjZ7ksecnXeg4PHHhxL9Wl9ISsTwkt8LkvZGQOOqzDo+pevyRy
	IXOMp1O9tGiC2MYPF9ximJlB1X2UyvtDJAhXbj9nMhNkv6x1zgswxzjCEc+p8VEk1JPUAVhkkFD
	QK0IW+STaHKcJEqfRIQAke7GVpfcZNAs0mEEioidj3VZ+wU7SleU6N6q7JxElfVqxh6nw23iqEA
	DZZ+RHOfZrBFSgI+FlLpz+gSfSdQsSjwaJ/d3pzLtV8r0Qk/jbAVTZt6r8JW8V9s+EaBc+R5IYr
	4yoOVl2Wbt0QGICJEP2R1Vcd6QH9fvE8w9rQ3qN7eU9mrSLfDpIbwG3haSYNcyd1QkLK0S7IMRs
	onhSH9pkiOoL0WHficjIYBLO5aw87TjSKdArF8L05fAv1dfOqcyQO97VuDV8CYq1dKkFLYuJvv3
	gjT8SsKuituoTBNkMNtg
X-Received: by 2002:a5d:64c9:0:b0:4a7:69c3:94d5 with SMTP id ffacd0b85a97d-4abb0e469cfmr61609724f8f.28.1796028503750;
        Mon, 30 Nov 2026 00:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm61761810f8f.30.2026.11.30.00.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:23 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v3 0/9] KVM: arm64: Fix kvm_reset_vcpu() and SError
 handling for nested virt
Date: Mon, 30 Nov 2026 11:48:12 +0300
Message-Id: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQqDMBREryJ/3YAmKrRXKUWS71hTSpR8FUG8e
 5N22+Ub3ryDBNFD6FYcFLF58VNIYC4F8WjDE8r3iUmXuq0qU6p+Wt0bHXbGvCS524yyVz1wg7p
 pXU3pOUcMfv9W748fy+pe4CWnsuGsQLloA495+hfNCp3nB+o0QXuiAAAA
X-Change-ID: 20261130-double_exception_v3-a92fc5e456b4
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Our formal proof work at Pereq found a way to trigger a WARN() by
injecting two SErrors.  That single patch evolved into 8 fixes and
a self test.

Changes in v3:
  PATCH 1: KVM: arm64: nv: Use a vcpu request to reprogram the PMU
  This is a new patch.  Sashiko found a sleeping in atomic bug.  Move
  kvm_pmu_nested_transition() to a vCPU request to fix this as Oliver
  Upton suggested.

  PATCH 3: KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
  Do this in kvm_reset_vcpu_core() which is the shared helper with s390
  as Suzuki Poulose suggested.

  PATCH 6: KVM: arm64: nv: Replace a pending SError when injecting a new one
  Improve the commit message as Oliver requested

Changes in v2:
  Added 7 new bug fixes and a selftest.
- Link to v2: https://lore.kernel.org/all/20261125-double_exception-v2-0-224689d8a764@pereq.eu/

Included in v1:
  [PATCH v2 7/8] KVM: arm64: nv: Re-inject a stored SError after the exit is handled
- Link to v1: https://patch.msgid.link/20261123-double_exception-v1-1-cd82b59a232d@pereq.eu

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
To: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
To: Joey Gouly <joey.gouly@arm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
To: Zenghui Yu <yuzenghui@huawei.com>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
To: Rusty Russell <rusty@rustcorp.com.au>
To: Marcelo Tosatti <mtosatti@redhat.com>
To: James Morse <james.morse@arm.com>
To: Sebastian Ott <sebott@redhat.com>
To: Eric Auger <eric.auger@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>
To: Sean Christopherson <seanjc@google.com>
To: Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>
Cc: Clément Blaudeau <clement@cryspen.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: kvmarm@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Cc: kvm@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>

---
Dan Carpenter (9):
      KVM: arm64: nv: Use a vcpu request to reprogram the PMU
      KVM: arm64: Drop an incomplete MMIO access when resetting a vcpu
      KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
      KVM: arm64: Discard a pending SError when resetting a vcpu
      KVM: arm64: nv: Discard nested SError in kvm_reset_vcpu()
      KVM: arm64: nv: Replace a pending SError when injecting a new one
      KVM: arm64: nv: Don't deliver a pending SError to the wrong guest
      KVM: arm64: nv: Re-inject a stored SError after the exit is handled
      KVM: arm64: selftests: Test that a vcpu reset clears the vcpu's state

 arch/arm64/include/asm/kvm_emulate.h           |   9 ++
 arch/arm64/include/asm/kvm_host.h              |   1 +
 arch/arm64/kvm/arm.c                           |   4 +
 arch/arm64/kvm/emulate-nested.c                |  18 ++-
 arch/arm64/kvm/inject_fault.c                  |  10 ++
 arch/arm64/kvm/nested.c                        |  16 +-
 arch/arm64/kvm/reset.c                         |   5 +
 tools/testing/selftests/kvm/Makefile.kvm       |   1 +
 tools/testing/selftests/kvm/arm64/vcpu_reset.c | 210 +++++++++++++++++++++++++
 9 files changed, 262 insertions(+), 12 deletions(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20261130-double_exception_v3-a92fc5e456b4

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

