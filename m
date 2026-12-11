Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013386;
	b=oV+l9Q3BSgIUMa1JEAXY/N/NyyMZHN0SaXdukt4kMomp+E3ku8bxU349ADVjKHI/ELNr
	 gi3zyVLPci48x+N/zTfSekpytN0QeHDrdZSQJbu2r9DwTK3ckluLBFyNqraoOhn/Z0YGW
	 BSzM0SOvdc3vZieiLjtsSGk0R8daaEsmWZhK2Xlcj/hu+ONyzy27V5XaS08YUdcWgtQYI
	 nU2wHub3rw5vj19T1jk4++4ZrTIP5v4ctJietZ7N8y9Qm9IoBtKv4AJIXE3ECWJVWkDco
	 kUe9ivVpaGxk2O+d9BzN9Ovk1qQoIXWoE248dZjRSKW7WV3Y90Sca3qSSO05DMEGQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
	b=pf6oCM25iJys010yR053c9LhSWRFahE/u2KAE8IU4FBGfHNVWFOXXw9fO+AXSxFDFnaW
	 KPNRWOZsRBgWarJH760rk7nolX0TDiTbaDWAOlEoMD9wYpsEqmkCX/qclxEZUC0HPxUvh
	 ORqLPgRk+aIKWw7OEeZS1pe/PtXHeCvHHOQHBb51xisWgXPvmakd8GxhIJa5zdfO1dr7j
	 ZP2oRm/PTVzJbzFoCpFEtNXN4C8fDULw1MIcP3hJmzwojXesorKOzhYY/HOyznjj1bjZ2
	 Nn1xeX0ekH163SXAgHn9nhvc10ga9ePjsOvya+O6jk0jww+CFV/Hz9jlQ1RrZL5e7zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XlBEoZx7;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0919606A6BA
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0919606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XlBEoZx7
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-47d75bcf3ebso929179fac.0
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013385; x=1797618185; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=XlBEoZx7+GtePO7cQVi31+c1kgDPBLq/MNH18LoAzUY+Limn2zzSxrYvOctH+MJLl6
         fm0Y+tRtFxefILjjWao+SUyPEAuQHW1Vznw5zsCLa2l6ALX2u85x0KtOqEiK6WYJc6Zd
         HxIFdvypOWx2+JvvcJNIdD22pE4Ef2JXc+t+sG5L+CDlJ/ixNzVhofU8M8fEsVx+ip/J
         37ejvInHd7lwp4r17ZYsk7KOI5vVcCdp/+ENmXg7KoFO+hmIcOAm7O5oNr03PC6N9p5I
         yDieoKmucaO8H5HrzImb72Ov1t5+/GzCBAS69dvNQQRN6pdaXv/LlRL8bshkvb2dQIa1
         /YcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013385; x=1797618185;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=qKqiEIQl7bXnk7vvleICFiLLssn7FjiRlLDnHVKJvhe6/TuBtNHB4W+t8hdimEH7M3
         ebeK5MVD4bbbDTukbrZtydR+MxvIlzu+mA2E/ZrqXM+HrKzhzJJLnBVjCiQ1p47aH3BK
         y92ESQCIG0Ls74n7z1GQbtKwBA4ra6bFzz10NnTbJ6msDCm9iaQiRXh96vqgEqgerL1t
         pvKxS/1zsn6ANtnyi+h8uFoXAilSDjZ/SdnfT6ez1YyGM1Hk2sWjiyZNyBEn57OHC5Pm
         Z8ZGYDsxVwHgmmV8GX24xtUtekypC+GWaAvRJxs/xe7ydCRhM+wtyhgUfE/AEutpxmWE
         hXwQ==
X-Forwarded-Encrypted: i=1; AL+hErHZ26hrMGkAvkj2G5PsewzB4OP97pP25sNB+my43Q9qMzllli7OUiIPsMF/95dvllge7sgKIuU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/qXXI/G4lC5p0k0h/2YBYcaK6KeQAXFLNktmFgSfc8pAj9oKGt
	HiR35oCqyTREHGU5iY5KXQ6lQNWTGUyx2BfpMB7gBspBii5ezKxIBIlWUdkGzci71AHdY+9DCU2
	fkS++HKYGh+DZjLDqV1ZJ8mAB/Q==
X-Received: from ioof4.prod.google.com ([2002:a5d:8264:0:b0:9ce:2f72:b1ea])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d1:b0:4ef:2584:78a3 with SMTP id 5614622812f47-57fc62a02e0mr4642653b6e.52.1797013384459;
 Fri, 11 Dec 2026 10:23:04 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:26 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-20-coltonlewis@google.com>
Subject: [PATCH v11 19/31] KVM: arm64: Allow kvm_vcpu_pmu_resync_el0() to
 resync filters in process context
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, kvm_vcpu_pmu_resync_el0() only scheduled
KVM_REQ_RESYNC_PMU_EL0 when called from interrupt context (such as an
IPI reprogramming host perf events). When perf_pmu_resched_update() is
invoked synchronously from process context during vCPU load/put to
reschedule host events around guest-reserved counters,
armv8pmu_enable_event() calls kvm_set_pmu_events() and
kvm_vcpu_pmu_resync_el0() in process context.

Update kvm_vcpu_pmu_resync_el0() to call kvm_vcpu_pmu_restore_guest()
directly when not in interrupt context so that newly rescheduled host
perf events have their EL0 exclusion filters applied immediately.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 8d8cfc71408db..4967e67b63989 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -213,14 +213,17 @@ void kvm_vcpu_pmu_resync_el0(void)
 {
 	struct kvm_vcpu *vcpu;
 
-	if (!has_vhe() || !in_interrupt())
+	if (!has_vhe())
 		return;
 
 	vcpu = kvm_get_running_vcpu();
 	if (!vcpu)
 		return;
 
-	kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	if (in_interrupt())
+		kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	else
+		kvm_vcpu_pmu_restore_guest(vcpu);
 }
 
 void kvm_host_pmu_init(struct arm_pmu *pmu)
-- 
2.56.1.987.g2ec0ab4260-goog

