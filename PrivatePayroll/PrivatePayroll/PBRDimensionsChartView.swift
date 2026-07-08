//
//  PBRDimensionsChartView.swift
//  Private Payroll
//
//  Diagrama em ponte: Dimensão Financeira ↔ PBR ↔ Dimensão Emocional.
//  A dimensão financeira pesa mais (~65%) que a emocional (~35%).
//

import SwiftUI

// MARK: - Modelo

struct PBRDimensionItem: Identifiable {
    let id = UUID()
    let label: String
    let icon: String
}

struct PBRGroup: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let items: [String]
}

enum PBRDimensionsModel {
    static let financialWeight: CGFloat = 0.65
    static let emotionalWeight: CGFloat = 0.35

    static let financialItems: [PBRDimensionItem] = [
        PBRDimensionItem(label: "Interest Rate", icon: "percent"),
        PBRDimensionItem(label: "Where salary is received", icon: "building.columns.fill"),
    ]

    static let emotionalItems: [PBRDimensionItem] = [
        PBRDimensionItem(label: "Trust in the institution", icon: "hand.raised.fill"),
        PBRDimensionItem(label: "Negotiation and human support", icon: "person.2.fill"),
    ]

    static let pbrGroups: [PBRGroup] = [
        PBRGroup(
            title: "Operação & benefícios",
            icon: "arrow.left.arrow.right",
            items: ["Transações", "Benefícios", "Pagamentos"]
        ),
        PBRGroup(
            title: "Crédito",
            icon: "creditcard.fill",
            items: ["Crédito", "Consignado", "Empréstimos"]
        ),
        PBRGroup(
            title: "Segurança & progressão",
            icon: "shield.checkered",
            items: ["Safety & progression", "Proteção", "Evolução financeira"]
        ),
        PBRGroup(
            title: "Reconhecimento & acesso",
            icon: "star.circle.fill",
            items: ["Recognition & Access", "Status", "Exclusividades"]
        ),
    ]
}

// MARK: - View principal

struct PBRDimensionsChartView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: NuDS.Spacing.lg) {
                headerSection
                weightLegend
                bridgeDiagram
                legendSection
            }
            .padding(NuDS.Spacing.lg)
            .screenEnter()
        }
        .background(NuDS.Color.backgroundSecondary)
        .navigationTitle("Modelo PBR")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: NuDS.Spacing.sm) {
            NuDSText(
                text: "Dimensões de decisão",
                variant: .titleXSmall,
                tone: .primary
            )
            NuDSText(
                text: "O PBR conecta o racional (financeiro) ao emocional. A dimensão financeira pesa mais na escolha do cliente.",
                variant: .paragraphSmallDefault,
                tone: .secondary
            )
        }
    }

    private var weightLegend: some View {
        HStack(spacing: NuDS.Spacing.md) {
            weightChip(
                label: "Financeira",
                weight: "65%",
                color: PBRChartStyle.financial,
                icon: "chart.bar.fill"
            )
            weightChip(
                label: "Emocional",
                weight: "35%",
                color: PBRChartStyle.emotional,
                icon: "heart.fill"
            )
        }
    }

    private func weightChip(label: String, weight: String, color: Color, icon: String) -> some View {
        HStack(spacing: NuDS.Spacing.sm) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(color)
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(NuDS.Color.contentDefault)
                Text(weight)
                    .font(.system(size: 11))
                    .foregroundStyle(NuDS.Color.contentSecondary)
            }
        }
        .padding(.horizontal, NuDS.Spacing.md)
        .padding(.vertical, NuDS.Spacing.sm)
        .background(color.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: NuDS.Radius.md))
    }

    private var bridgeDiagram: some View {
        PBRBridgeDiagram()
            .frame(minHeight: 520)
    }

    private var legendSection: some View {
        VStack(alignment: .leading, spacing: NuDS.Spacing.sm) {
            NuDSText(text: "Como ler", variant: .labelMediumStrong, tone: .primary)
            NuDSText(
                text: "As setas mostram como o PBR traduz fatores financeiros e emocionais em experiências concretas no produto.",
                variant: .paragraphSmallDefault,
                tone: .secondary
            )
        }
        .padding(NuDS.Spacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(NuDS.Color.surfaceDefault)
        .clipShape(RoundedRectangle(cornerRadius: NuDS.Radius.lg))
        .overlay(
            RoundedRectangle(cornerRadius: NuDS.Radius.lg)
                .stroke(NuDS.Color.borderDefault, lineWidth: 1)
        )
    }
}

// MARK: - Diagrama em ponte

private enum PBRChartStyle {
    static let financial = Color(hex: "1A6FD4")
    static let emotional = Color(hex: "D4537E")
    static let pbr = NuDSPrimitives.Purple.p60
    static let connector = NuDSPrimitives.Gray.g50.opacity(0.5)
}

private struct PBRBridgeDiagram: View {
    var body: some View {
        GeometryReader { geo in
            let financialHeight = geo.size.height * PBRDimensionsModel.financialWeight * 0.42
            let emotionalHeight = geo.size.height * PBRDimensionsModel.emotionalWeight * 0.42
            let pbrHeight = geo.size.height * 0.28
            let gap: CGFloat = 12

            ZStack {
                connectorLines(
                    financialBottom: financialHeight,
                    pbrTop: financialHeight + gap,
                    pbrBottom: financialHeight + gap + pbrHeight,
                    emotionalTop: financialHeight + gap + pbrHeight + gap
                )

                VStack(spacing: gap) {
                    dimensionCard(
                        title: "Dimensão Financeira",
                        subtitle: "Pesa mais na decisão",
                        items: PBRDimensionsModel.financialItems,
                        accent: PBRChartStyle.financial,
                        height: financialHeight
                    )

                    pbrCenterCard(height: pbrHeight)

                    dimensionCard(
                        title: "Dimensão Emocional",
                        subtitle: "Confiança e relacionamento",
                        items: PBRDimensionsModel.emotionalItems,
                        accent: PBRChartStyle.emotional,
                        height: emotionalHeight
                    )
                }
            }
        }
    }

    private func connectorLines(
        financialBottom: CGFloat,
        pbrTop: CGFloat,
        pbrBottom: CGFloat,
        emotionalTop: CGFloat
    ) -> some View {
        Canvas { context, size in
            let midX = size.width / 2
            let inset: CGFloat = 24

            var pathDown = Path()
            pathDown.move(to: CGPoint(x: inset, y: financialBottom - 4))
            pathDown.addCurve(
                to: CGPoint(x: midX, y: pbrTop + 4),
                control1: CGPoint(x: inset, y: financialBottom + 20),
                control2: CGPoint(x: midX - 40, y: pbrTop - 8)
            )
            var pathDownRight = Path()
            pathDownRight.move(to: CGPoint(x: size.width - inset, y: financialBottom - 4))
            pathDownRight.addCurve(
                to: CGPoint(x: midX, y: pbrTop + 4),
                control1: CGPoint(x: size.width - inset, y: financialBottom + 20),
                control2: CGPoint(x: midX + 40, y: pbrTop - 8)
            )

            var pathUpLeft = Path()
            pathUpLeft.move(to: CGPoint(x: inset, y: emotionalTop + 4))
            pathUpLeft.addCurve(
                to: CGPoint(x: midX, y: pbrBottom - 4),
                control1: CGPoint(x: inset, y: emotionalTop - 20),
                control2: CGPoint(x: midX - 40, y: pbrBottom + 8)
            )
            var pathUpRight = Path()
            pathUpRight.move(to: CGPoint(x: size.width - inset, y: emotionalTop + 4))
            pathUpRight.addCurve(
                to: CGPoint(x: midX, y: pbrBottom - 4),
                control1: CGPoint(x: size.width - inset, y: emotionalTop - 20),
                control2: CGPoint(x: midX + 40, y: pbrBottom + 8)
            )

            let style = StrokeStyle(lineWidth: 2, lineCap: .round, dash: [6, 4])
            context.stroke(pathDown, with: .color(PBRChartStyle.connector), style: style)
            context.stroke(pathDownRight, with: .color(PBRChartStyle.connector), style: style)
            context.stroke(pathUpLeft, with: .color(PBRChartStyle.connector), style: style)
            context.stroke(pathUpRight, with: .color(PBRChartStyle.connector), style: style)

            drawArrow(context: &context, at: CGPoint(x: midX, y: pbrTop + 10), pointing: .down)
            drawArrow(context: &context, at: CGPoint(x: midX, y: pbrBottom - 10), pointing: .up)
        }
        .allowsHitTesting(false)
    }

    private enum ArrowDirection { case up, down }

    private func drawArrow(context: inout GraphicsContext, at point: CGPoint, pointing direction: ArrowDirection) {
        var arrow = Path()
        let size: CGFloat = 6
        switch direction {
        case .down:
            arrow.move(to: CGPoint(x: point.x - size, y: point.y - size))
            arrow.addLine(to: CGPoint(x: point.x, y: point.y))
            arrow.addLine(to: CGPoint(x: point.x + size, y: point.y - size))
        case .up:
            arrow.move(to: CGPoint(x: point.x - size, y: point.y + size))
            arrow.addLine(to: CGPoint(x: point.x, y: point.y))
            arrow.addLine(to: CGPoint(x: point.x + size, y: point.y + size))
        }
        context.stroke(arrow, with: .color(PBRChartStyle.pbr), lineWidth: 2)
    }

    private func dimensionCard(
        title: String,
        subtitle: String,
        items: [PBRDimensionItem],
        accent: Color,
        height: CGFloat
    ) -> some View {
        VStack(alignment: .leading, spacing: NuDS.Spacing.sm) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(NuDS.Color.contentDefault)
                    Text(subtitle)
                        .font(.system(size: 11))
                        .foregroundStyle(NuDS.Color.contentSecondary)
                }
                Spacer()
                Circle()
                    .fill(accent.opacity(0.15))
                    .frame(width: 32, height: 32)
                    .overlay(
                        Image(systemName: accent == PBRChartStyle.financial ? "dollarsign.circle.fill" : "heart.circle.fill")
                            .font(.system(size: 16))
                            .foregroundStyle(accent)
                    )
            }

            VStack(spacing: NuDS.Spacing.xs) {
                ForEach(items) { item in
                    HStack(spacing: NuDS.Spacing.sm) {
                        Image(systemName: item.icon)
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(accent)
                            .frame(width: 20)
                        Text(item.label)
                            .font(.system(size: 13))
                            .foregroundStyle(NuDS.Color.contentDefault)
                            .fixedSize(horizontal: false, vertical: true)
                        Spacer(minLength: 0)
                    }
                    .padding(.horizontal, NuDS.Spacing.sm)
                    .padding(.vertical, NuDS.Spacing.xs)
                    .background(accent.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: NuDS.Radius.sm))
                }
            }
        }
        .padding(NuDS.Spacing.md)
        .frame(maxWidth: .infinity, minHeight: height, alignment: .topLeading)
        .background(
            RoundedRectangle(cornerRadius: NuDS.Radius.lg)
                .fill(NuDS.Color.surfaceDefault)
        )
        .overlay(
            RoundedRectangle(cornerRadius: NuDS.Radius.lg)
                .stroke(accent.opacity(0.35), lineWidth: 2)
        )
    }

    private func pbrCenterCard(height: CGFloat) -> some View {
        VStack(spacing: NuDS.Spacing.sm) {
            HStack(spacing: NuDS.Spacing.sm) {
                Image(systemName: "link.circle.fill")
                    .font(.system(size: 22))
                    .foregroundStyle(PBRChartStyle.pbr)
                VStack(alignment: .leading, spacing: 2) {
                    Text("PBR")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(PBRChartStyle.pbr)
                    Text("Ponte entre dimensões")
                        .font(.system(size: 11))
                        .foregroundStyle(NuDS.Color.contentSecondary)
                }
                Spacer()
            }

            LazyVGrid(
                columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8)],
                spacing: 8
            ) {
                ForEach(PBRDimensionsModel.pbrGroups) { group in
                    pbrGroupTile(group)
                }
            }
        }
        .padding(NuDS.Spacing.md)
        .frame(maxWidth: .infinity, minHeight: height, alignment: .topLeading)
        .background(
            RoundedRectangle(cornerRadius: NuDS.Radius.lg)
                .fill(
                    LinearGradient(
                        colors: [
                            NuDSPrimitives.Purple.p10,
                            NuDS.Color.surfaceDefault,
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: NuDS.Radius.lg)
                .stroke(PBRChartStyle.pbr.opacity(0.5), lineWidth: 2.5)
        )
        .shadow(color: PBRChartStyle.pbr.opacity(0.12), radius: 8, y: 4)
    }

    private func pbrGroupTile(_ group: PBRGroup) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 4) {
                Image(systemName: group.icon)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(PBRChartStyle.pbr)
                Text(group.title)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(NuDS.Color.contentDefault)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Text(group.items.joined(separator: " · "))
                .font(.system(size: 9))
                .foregroundStyle(NuDS.Color.contentSecondary)
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(8)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(PBRChartStyle.pbr.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: NuDS.Radius.sm))
    }
}

// MARK: - Preview

struct PBRDimensionsChartView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            PBRDimensionsChartView()
        }
    }
}
