Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157911;
	b=kcsdg5HA/LBGBR7xTan4I5Q4z4DNuyn73uEC1yzeVxSU0JG12BzuTb/JdbEM9KK/0yZl
	 9uHyCNjWZbSwqo5HxWVKTeE7j1m5/tUzVm8HuSRdguIkDFY2HwETNgUNQ4heBqLCOubbs
	 6JMuGFj43TYQXbqoHUjgZizIe6rIMnXzKB8bz5g4PAp8//CHBIv8fuhOdFwJ59ZlcirZd
	 OpHRaZXXszJixjIHMOHzwbc5fgHX9i2MFH6Zo63x96+hhKSsGQ0YYBAXVfHca+G097xrv
	 0CSG4Zuq0vGls/0opaUdv9rYFAnOokWOENlXtaXqAPPn2dWNmpSzyDhk0e0EubYLH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157911;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=z59oSzyUCuzcgC6ejc3BszidvxHERBW9cK1w0dD6PlM=;
	b=H1SgaV4gZyiMWF5+40St8GBV/Jf2X6V1kIx1NkOhwHr8lh2Rrz1aSKY9tyJPMb9LguKn
	 omo+j6rID1qXZrVGa40/flh8Zn0uIrzqg26z8upnaK8cosrkJWDEQ2nke/IT+PQ6JKT7P
	 g0wjxlTbBY9ry+d5xQBSxgu2AwAeMjtMjmC049kMFxE4k8FTj6NN05qIieMnp7SI6cWy5
	 8j0i+H31jLXPHUbyzHLJLZitBl1eqvkLRborSPvIwQhgaElVpKMP6WJw5L5CXaCE9Q0n0
	 fsOxUFWiVvZu1t9ClniXSh3+Z7HLs8/C1FrCDOm9kQW7OXUnlZBf0P/grtHKpvW2ZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCw5V4f7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2211606A327;
	Tue,  1 Dec 2026 20:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCw5V4f7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687721F00923;
	Tue,  1 Dec 2026 20:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157910;
	bh=z59oSzyUCuzcgC6ejc3BszidvxHERBW9cK1w0dD6PlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MCw5V4f7cP1BBIvJ73o4iD1aYkUf2EYgpAAlN0h3an+JNMEjtvtF+9LVUniOMirY8
	 +jQOROFZlAtjOQiM2dhnenQixbBrF6fy66Hh+e/NH4B6nHqB/gaZAvO+t/PA57X4lS
	 wnhuQIDb2aOdlRuoo3Dbkjwtma+aNEybMz0yF1c/3nGWDkynYINRQvXNSP2n/gsv6f
	 nt9C9Ardwb3hZc8YMNvUlSlnv2W9kWi2rK0SE0sM8iTOgkTESxBH91uzNRJQxR8LwU
	 GYzqrDAgjmy34X6fS5h/UMqpZyZA2mvLKAvV8zZvwC8C4o33Uf5nq3kWTsT6JD3fzh
	 QOH1rgReFKkZw==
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
Subject: [PATCH 2/4] perf kvm stat: Add new 'ARM_EXCEPTION_FIQ' exception type
Date: Tue,  1 Dec 2026 12:45:00 -0800
Message-ID: <20261201204502.1813335-3-oupton@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201204502.1813335-1-oupton@kernel.org>
References: <20261201204502.1813335-1-oupton@kernel.org>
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

Align the tools definition with the corresponding kernel definition.

Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 tools/perf/util/kvm-stat-arch/arm64_exception_types.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/perf/util/kvm-stat-arch/arm64_exception_types.h b/tools/perf/util/kvm-stat-arch/arm64_exception_types.h
index bf827f19ace0..7dafd0fc941e 100644
--- a/tools/perf/util/kvm-stat-arch/arm64_exception_types.h
+++ b/tools/perf/util/kvm-stat-arch/arm64_exception_types.h
@@ -10,6 +10,7 @@
 #define ARM_EXCEPTION_EL1_SERROR	1
 #define ARM_EXCEPTION_TRAP		2
 #define ARM_EXCEPTION_IL		3
+#define ARM_EXCEPTION_FIQ		4
 /* The hyp-stub will return this for any kvm_call_hyp() call */
 #define ARM_EXCEPTION_HYP_GONE		HVC_STUB_ERR
 
@@ -18,6 +19,7 @@
 	{ARM_EXCEPTION_EL1_SERROR,	"SERROR"	},	\
 	{ARM_EXCEPTION_TRAP,		"TRAP"		},	\
 	{ARM_EXCEPTION_IL,		"ILLEGAL"	},	\
+	{ARM_EXCEPTION_FIQ,		"FIQ"		},	\
 	{ARM_EXCEPTION_HYP_GONE,	"HYP_GONE"	}
 
 /* Per asm/esr.h */
-- 
2.47.3

