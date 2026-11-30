Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057020;
	b=sAlps8pTuKR9mtttFixDLTXmk8excTjOqfBymBqgfhn/Yg5LI3OWRu7/sLEqxbRZ2aHD
	 Ae3LHdFYFbjmqJlrgVeJB2h1QTnrQhE9AeggdD+l7DqAZn9LSkWIZTy03rkpvMhOX8MN/
	 MRHn9VpW/50R7vWoX8LB2ZjeGw6SpNTB7BdK3NuNL/TxKTkNTJz68GgOsHvPifOMcR7PY
	 nH4ZlFjM0S0L3zZsm6YbRrPqRN3/GulpOMjTlazvQMje7PEgugkIdWmNSxcjw1SatFhZG
	 ly4CN3iSjljoc49x1bnAV1B87dkSP0PZsY58xZOIwQzXhtpuk54zWLmauaPU18jjbjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057020;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=i22lKNDAWw9HnSByxO8ONsa7jAmpipJIFAoDWnMlWFY=;
	b=1qNJ+avrhIpWR8ZMO8HTsKVsG4loWEWMrcBqDI5HEp2i/ovB9O0MVDnYyNFcXN4b3tD0
	 feLNnyZT2B5kyDdC+ZofXnmhXAZoH/apCkl+IwfzoeP2295KLTb6fJfLQiJINXHdqj6GS
	 joW3oCs+wbTiJbmBWLtofPDshLmE79qhu2cUsfttPsw0VjF3KNFdPn3L3exNps/phUsGT
	 Ypj7O+SrnpP2gZp1aB6vawVVK5sw8m9JdjaPIT8jmckbOik/KSaMdFN+uADVwCs25jXSt
	 OhRcj3t+inoZ1ynP/05fZMdA664vp0Gm9Nq8f7KreAw0AZUsuzI0k1Tua2Sb5KAJxvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biS2mcyB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6849F606A330;
	Mon, 30 Nov 2026 16:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biS2mcyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9DA81F00923;
	Mon, 30 Nov 2026 16:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057020;
	bh=i22lKNDAWw9HnSByxO8ONsa7jAmpipJIFAoDWnMlWFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=biS2mcyBBWRZneHHATwRq7GYn+Cg5y86/rrbYHlyjFFh1L8XiLwJl88fBoHpcyQ/y
	 kU1N3J/hBs5qwccMWFbqkGBndoYNkoy1xFDJtNFwiubuogx1ZdH/sMPdEeaEyOSLW1
	 ifFmg8UOq9uvINHoAT0iCxxaFXzXlv2yp+xhgK/ZjQsm5KTcOATtK7lVM9QqJqBBVu
	 ErPWOv3MOOY07myHhKFB58QhhBa4lCz2r/368Et6c+gNaXaVgQ4nebM+UV1QvagNPC
	 YtBYyGKObP4DzJ6IhuhEkNEJg9BtHvqHUNkltoN6nYZo1ODLjh4Dr9F5WjdNmMf+0G
	 4rKvIyena6CIQ==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:50 +0000
Subject: [PATCH v22 09/16] KVM: arm64: Fully implement GCS in the stage-1
 walker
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arm64-gcs-v22-9-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
In-Reply-To: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>, 
 Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
 Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, 
 linux-doc@vger.kernel.org, kvmarm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1739; i=broonie@kernel.org;
 h=from:subject:message-id; bh=KaY9oMJvFMJsXViTp9Ne7+frZDSR4+bs3TabqR39o+Q=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7dfYpIJkQjabbqseNntdaXeDhFf97/cwuYqczj4U
 OLOaKYfHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjI49kM/2y/KQRvdouM/h7A
 8GzZ9SMafvE/Lx150vRjzdwvaT031RoZGU7/61aZ8ydReqvINoaDOu/vBkYefFwbN++hbkuz6J3
 J07gA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

When the VM exposes FEAT_GCS the GCS encoding 0b1001 grants read and
GCS access.  In the EL1&0 and EL2&0 translation regimes, DDI0487 R_VFPJF
removes all base permissions when privileged execute or GCS access
coincides with unprivileged write or GCS access.  Include it on both
sides of that check so software AT reports the same permission fault as
hardware.

Note that (as with the current code's handling of readability for GCS
pages) we don't gate anything on the guest having FEAT_GCS, this matches
the hardware behaviour if a guest uses this encoding on a host with GCS.
A guest that does not see FEAT_GCS should not be creating any pages with
GCS permissions and the effects are only visible within the guest.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/kvm/at.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 30d8f062b2c2..42180f694093 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1128,7 +1128,7 @@ static void compute_s1_hierarchical_permissions(struct kvm_vcpu *vcpu,
 		(wr)->uwxn = (v);	\
 	} while (0)
 
-/* Similar to AArch64.S1IndirectBasePermissions(), without GCS  */
+/* Decode the read, write and execute bits of S1IndirectBasePermissions(). */
 #define set_perms(w, wr, ip)						\
 	do {								\
 		/* R_LLZDZ */						\
@@ -1222,7 +1222,7 @@ static void compute_s1_indirect_permissions(struct kvm_vcpu *vcpu,
 	wr->uov = wi->e0poe && !(up & BIT(3));
 
 	/* R_VFPJF */
-	if (wr->px && wr->uw) {
+	if ((wr->px || pp == PIE_GCS) && (wr->uw || up == PIE_GCS)) {
 		set_priv_perms(wr, false, false, false);
 		set_unpriv_perms(wr, false, false, false);
 	}

-- 
2.47.3

